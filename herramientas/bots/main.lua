-- Bots que juegan con distintas estrategias para ver si se gana dinero
local mercado = require "src.mercado"
local partida = require "src.partida"
local generador = require "src.generador"
local sobres = require "datos.sobres"
local datos = require "datos.mercado"
local calendario = require "src.calendario"
local directo = require "src.directo"

-- en directo: cada sobre trae seguidores y propinas (sin chat ni tiempo real)
local enDirecto = false
local VENTA, COSTE, FACTOR = 0, 0, 1
local seguidoresSueltos = 0

-- lo que pasa en cada partida, para medir las mejoras (se pone a 0 al empezar)
local E = {}
local function nuevasCuentas()
    E = { sobres = 0, valorSobres = 0, movil = 0, ventaDirecto = 0, vendidosDirecto = 0 }
end
nuevasCuentas()

local abiertosHoy, LIMITE = 0, math.huge
local function abrir(tipo, primera)
    abiertosHoy = abiertosHoy + 1
    local defs, gp = generador.sobre(tipo)
    E.sobres = E.sobres + 1
    for _, d in ipairs(defs) do
        E.valorSobres = E.valorSobres + mercado.valorExacto(d.id, primera)
        partida.anadir(d.id, primera)
    end
    if enDirecto then
        local esp = directo.espectadoresBase(partida.canal.seguidores)
        local seg, propinas = directo.simularSobre(esp, defs, gp, FACTOR)
        seguidoresSueltos = seguidoresSueltos + seg
        local enteros = math.floor(seguidoresSueltos)
        partida.canal.seguidores = partida.canal.seguidores + enteros
        seguidoresSueltos = seguidoresSueltos - enteros
        partida.dinero = partida.dinero + propinas
        partida.canal.propinas = partida.canal.propinas + propinas
    end
end

-- vender por el movil: se queda la mejor de unas 3 ofertas (BUENA REPUTACION
-- hace mas probables las altas) menos la comision (CUENTA PRO la rebaja)
local function venderMovil(id, uids)
    local A = datos.anuncios
    local total = 0
    for _, u in ipairs(uids) do
        local c = partida.copia(id, u)
        local r = math.max(love.math.random(), love.math.random(), love.math.random()) ^ partida.efecto("regateo")
        local f = (A.rango[1] + r * (partida.techoOferta() - A.rango[1])) * (1 - mercado.comision())
        total = total + math.floor(mercado.valorExacto(id, c.p) * f)
        mercado.vendida(id, 0.5)
    end
    local antes = partida.dinero
    partida.venderCopias(id, uids)
    partida.dinero = antes + total
    E.movil = E.movil + total
end

local function venderRepes(movil)
    local o = { todo = false, primeras = true, proteccion = "todo" }
    if movil then
        -- a mano: todas menos una de cada
        for id, l in pairs(partida.inv) do
            local uids = {}
            for k = 2, #l do uids[#uids + 1] = l[k].u end
            if #uids > 0 then venderMovil(id, uids) end
        end
    else
        partida.venderLote(o)
    end
end

local function enTienda()
    local lista = {}
    for _, t in ipairs(sobres.lista) do
        local precio, primera = mercado.enTienda(t)
        if precio then lista[#lista + 1] = { t = t, primera = primera, d = select(2, calendario.fase(t.set, mercado.dia())).d } end
    end
    return lista
end

-- abre todos los sobres guardados (los de premio tambien)
local function abrirGuardados(guardar)
    for _, t in ipairs(sobres.lista) do
        local quedan = guardar and partida.sobres(t.id, false) or partida.sobres(t.id)
        for _ = 1, quedan do
            if enDirecto and abiertosHoy >= LIMITE then return end
            local tipo, primera = partida.sacarSobre(t.id)
            if tipo then abrir(tipo, primera) end
        end
    end
end

local function comprarYAbrir(filtro)
    for _, x in ipairs(enTienda()) do
        if not filtro or filtro(x) then
            local n = math.min(partida.maxCompra(x.t), 10)
            if n > 0 then partida.comprar(x.t, n) end
        end
    end
    abrirGuardados()
end

-- minutos de directo al dia (MINUTOS=20 ./bots.sh)
local MINUTOS = tonumber(os.getenv("MINUTOS") or "10")
-- sobres por minuto abiertos en directo (RITMO=9: como un jugador rapido)
local RITMO = tonumber(os.getenv("RITMO") or "5")
LIMITE = MINUTOS * RITMO
-- lo que da cada sobre si se abre mas rapido de lo normal (src/directo.lua)
FACTOR = math.min(1, require("datos.directo").ritmo.normal / RITMO)
local datosDirecto = require "datos.directo"
local datosMejoras = require "datos.mejoras"
local vendedores = require "src.vendedores"

-- venta de sobres en directo: los compradores de MINUTOS minutos se llevan
-- sobres guardados al precio de mercado con margen (como directo.reservar).
-- Cada uno pide un sobre, varios del mismo set o un producto entero (blister,
-- tin, caja) si tiene su mejora VENDER; el producto se paga a su valor de mercado
local productos = require "datos.productos"
local VENDER = { { "blister", "vender_blister" }, { "tin", "vender_tin" }, { "caja", "vender_caja" } }
local function quePide(t)
    local V = datosDirecto.venta
    local W = V.pedir
    local ops = { { n = 1, w = W.sobre }, { n = love.math.random(2, V.maxVarios), w = W.varios } }
    for _, x in ipairs(VENDER) do
        local mas = partida.efecto(x[2])
        local prod = productos[x[1]]
        if mas > 0 and (not prod.sets or prod.sets[t.set]) then ops[#ops + 1] = { n = prod.sobres, w = W[x[1]] * mas, pid = x[1] } end
    end
    local total = 0
    for _, o in ipairs(ops) do total = total + o.w end
    local r = love.math.random() * total
    for _, o in ipairs(ops) do
        r = r - o.w
        if r <= 0 then return o end
    end
    return ops[1]
end

local function venderEnDirecto()
    if partida.nivelMejora("venta") < 1 then return 0 end
    local V = datosDirecto.venta
    local esp = directo.espectadoresBase(partida.canal.seguidores)
    if esp < V.espectadoresMin then return 0 end
    local perfil = partida.efecto("perfil")
    -- MAS PEDIDOS: caben mas compradores a la vez, sube el tope por minuto igual
    local tope = V.maxPorMinuto * (1 + (perfil - 1) * 0.5) * directo.maxPedidos() / V.max
    local n = math.floor(math.min(tope, (V.porMinuto + esp * V.porEspectador) * perfil) * MINUTOS)
    local vendidos = 0
    for _ = 1, n do
        local lista = {}
        for _, t in ipairs(sobres.lista) do if partida.sobres(t.id) > 0 then lista[#lista + 1] = t end end
        if #lista == 0 then break end
        local t = lista[love.math.random(#lista)]
        local o = quePide(t)
        if partida.sobres(t.id) < o.n then o = { n = 1 } end
        local margen = V.margen[1] + love.math.random() * (V.margen[2] - V.margen[1]) + math.min(V.margenMax, esp * V.margenPorEspectador)
        margen = 1 + (margen - 1) * partida.efecto("aro")
        local precio, mercadoP = 0, 0
        for k = 1, o.n do
            local tipo, primera = partida.sacarSobre(t.id)
            local p1 = mercado.sellado(t, primera) or mercado.sellado(t, not primera) or t.precio
            mercadoP = mercadoP + p1
            if o.pid then
                -- como directo.precioPedido: sin la rebaja de sellado
                if k == 1 then precio = mercado.valorProd(productos[o.pid], t, primera) / sobres.caja.valor end
            else
                precio = precio + p1
            end
            -- las cartas son del comprador: solo cuentan seguidores y propinas
            local defs, gp = generador.sobre(tipo)
            local seg, propinas = directo.simularSobre(esp, defs, gp, FACTOR)
            if defs and seg then
                -- al comprador le toca algo bueno: seguidores de suerte
                for _, def in ipairs(defs) do
                    if require("datos.rarezas")[def.rareza].nivel >= 4 then seg = seg + V.seguidoresSuerte break end
                end
            end
            seguidoresSueltos = seguidoresSueltos + seg
            partida.dinero = partida.dinero + propinas
            partida.canal.propinas = partida.canal.propinas + propinas
            vendidos = vendidos + 1
            abiertosHoy = abiertosHoy + 1
        end
        local cobro = math.floor(precio * margen / 10 + 0.5) * 10
        partida.dinero = partida.dinero + cobro
        VENTA = (VENTA or 0) + cobro
        E.ventaDirecto = E.ventaDirecto + cobro
        E.vendidosDirecto = E.vendidosDirecto + o.n
        COSTE = (COSTE or 0) + mercadoP
        if abiertosHoy >= LIMITE then break end
    end
    local enteros = math.floor(seguidoresSueltos)
    partida.canal.seguidores = partida.canal.seguidores + enteros
    seguidoresSueltos = seguidoresSueltos - enteros
    return vendidos
end

local function comprarTodo(filtro)
    for _, x in ipairs(enTienda()) do
        if not filtro or filtro(x) then
            local n = math.min(partida.maxCompra(x.t), 25)
            if n > 0 then partida.comprar(x.t, n) end
        end
    end
end

-- compra la mejora mas barata que se pueda comprar (arbol: su camino y lo
-- que pide de otra rama) si le sobra "veces" lo que cuesta (3 sin decir)
local function comprarMejoras(grupos, veces, reserva)
    local mejor, coste
    for _, m in ipairs(datosMejoras) do
        if grupos[m.grupo] and not partida.faltaMejora(m) then
            local c = partida.costeMejora(m)
            if c and (not coste or c < coste) then mejor, coste = m, c end
        end
    end
    if mejor and partida.dinero > coste * (veces or 3) and partida.dinero - coste >= (reserva or 0) then
        return partida.comprarMejora(mejor)
    end
end

local TODAS = { directo = true, venta = true, suerte = true, tienda = true, mesa = true }

-- las de dinero primero, en este orden, en cuanto le llega (ROMPE ECONOMIA)
local DE_DINERO = { "venta", "comision", "proveedor", "mayorista", "cupo", "blister", "tin", "distribuidor", "micro", "aro",
    "velocidad", "perfil", "pedidos", "vender_blister", "vender_tin", "vender_caja", "regateo" }

local function inflaria(t, n)
    local _, primera = mercado.enTienda(t)
    if not primera then return false end
    local e = mercado.estado.sets[t.set]
    return e.comprados + n > e.tirada * e.cuota
end

-- lo que hace meneses cada dia, sin las mejoras
local GASTO = 0
local function rutinaMeneses()
    local antes = partida.dinero
    -- no compra si ya tiene sobres para 2 dias de directo (abrir y vender, ~2 LIMITE al dia); STOCK=0: compra todo
    local dias = tonumber(os.getenv("STOCK") or "2")
    local lleno = dias > 0 and partida.sobresGuardados() >= dias * LIMITE * 2
    if not lleno then comprarTodo() end
    for _, x in ipairs(lleno and {} or enTienda()) do
        -- cajas de 1ª ed solo sin pasarse de su parte de la tirada (si no, se imprimen mas y valen menos)
        while not inflaria(x.t, sobres.caja.sobres) and partida.comprarCaja(x.t) do end
        -- y los demas productos (ETB, tins, blisters): se abren al momento
        if os.getenv("PRODUCTOS") ~= "no" then
            for _, prod in ipairs(mercado.productosDe(x.t, true)) do
                while not inflaria(x.t, prod.sobres) and partida.comprarProd(prod, x.t) do end
                while partida.vaciarProd(prod.id, x.t) do end
            end
        end
    end
    for _, t in ipairs(sobres.lista) do
        for _, pr in ipairs({ true, false }) do
            local s = mercado.sellado(t, pr) or (mercado.enTienda(t))
            for _, o in ipairs(lleno and {} or vendedores.deCaja(t, pr)) do
                while s and o.quedan > 0 and o.precio < s * 18 and vendedores.comprar(o) do end
            end
        end
        while partida.cajasDe(t.id) > 0 do
            partida.abrirCaja(t)
            partida.meterSobres(t.id, partida.cajaAbierta.quedan, partida.cajaAbierta.primera)
            partida.cajaAbierta = nil
        end
    end
    -- lo que ha gastado hoy en la tienda y en cajas: lo guarda para manana
    GASTO = math.max(0, antes - partida.dinero)
    venderEnDirecto()
    enDirecto = true
    abrirGuardados()
    enDirecto = false
    -- lo bueno por el movil, lo demas rapido
    for id, l in pairs(partida.inv) do
        local uids = {}
        for k = 1, #l do
            if mercado.valorExacto(id, l[k].p) >= 300 then uids[#uids + 1] = l[k].u end
        end
        if #uids > 0 then venderMovil(id, uids) end
    end
    partida.venderLote({ todo = true, primeras = true, proteccion = "todo" })
end

local mejoraPorId = {}
for _, m in ipairs(datosMejoras) do mejoraPorId[m.id] = m end

local CURIOSO = false
local ESTRATEGIAS
ESTRATEGIAS = {
    nada = function() end,
    -- compra todo lo que puede del set mas barato, abre y vende repes rapido
    abreRapido = function()
        comprarYAbrir()
        venderRepes(false)
    end,
    -- igual pero vende por el movil
    abreMovil = function()
        comprarYAbrir()
        venderRepes(true)
    end,
    -- solo compra los primeros dias de un set nuevo, abre y vende por el movil
    lanzamiento = function()
        comprarYAbrir(function(x) return x.primera and x.d < 4 end)
        venderRepes(true)
    end,
    -- lanzamiento + guarda la mitad de los sobres de 1ª ed cerrados y los vende al doble
    mixto = function()
        for _, x in ipairs(enTienda()) do
            if x.primera then
                local n = math.min(partida.maxCompra(x.t), 10)
                if n > 0 then partida.comprar(x.t, n) end
            end
        end
        -- abre los de lanzamiento y los de premio; el resto se guarda
        for _, t in ipairs(sobres.lista) do
            local f, i = calendario.fase(t.set, mercado.dia())
            local abre = (f == "impresion" and i.d < 4) and partida.sobres(t.id) or partida.sobres(t.id, false)
            for _ = 1, abre do
                local tipo, primera = partida.sacarSobre(t.id)
                if tipo then abrir(tipo, primera) end
            end
            local v = mercado.sellado(t, true)
            if v and partida.sobres(t.id, true) > 0 and v >= t.precio * 2 then partida.venderSobres(t, partida.sobres(t.id, true), true) end
        end
        venderRepes(true)
    end,
    -- como abreRapido pero abriendo siempre en directo
    directo = function()
        enDirecto = true
        comprarYAbrir()
        venderRepes(false)
        enDirecto = false
    end,
    -- EL QUE SABE: compra en tienda y lo revende en directo de venta; abre
    -- en directo lo que no vende, mejoras de directo y venta
    vendeDirecto = function()
        comprarTodo()
        venderEnDirecto()
        enDirecto = true
        abrirGuardados()
        enDirecto = false
        venderRepes(true)
        comprarMejoras({ directo = true, venta = true, tienda = true })
    end,
    -- MENESES: como juego yo. Compra todo en la tienda, las cajas
    -- de la tienda y las de los vendedores que salgan por debajo de sus sobres,
    -- las rompe para vender sobres en directo, abre el resto en directo, vende
    -- rapido lo malo y por el movil lo bueno, y mejora
    -- conoce el arbol: compra de una en una cuando le sobra el doble, sin dejar de comprar sobres
    meneses = function()
        rutinaMeneses()
        for _ = 1, 5 do if not comprarMejoras(TODAS, 1, GASTO) then break end end
    end,
    -- SUELO: como meneses pero solo compra VENTA EN DIRECTO
    sinMejoras = function()
        rutinaMeneses()
        local m = mejoraPorId.venta
        if partida.costeMejora(m) and partida.dinero >= partida.costeMejora(m) then partida.comprarMejora(m) end
    end,
    -- ROMPE ECONOMIA: como meneses, pero va a por las de dinero en cuanto le llega
    rompeEconomia = function()
        rutinaMeneses()
        for _, id in ipairs(DE_DINERO) do
            local m = mejoraPorId[id]
            local c = partida.costeMejora(m)
            while c and not partida.faltaMejora(m) and partida.dinero - c >= GASTO do partida.comprarMejora(m) c = partida.costeMejora(m) end
        end
        for _ = 1, 5 do if not comprarMejoras(TODAS, 1, GASTO) then break end end
    end,
    -- SOLO_MEJORA=aro: como sinMejoras llenando solo esa mejora, nivel a nivel en cuanto le llega
    solo = function()
        ESTRATEGIAS.sinMejoras()
        local m = mejoraPorId[os.getenv("SOLO_MEJORA") or ""]
        -- primero lo que pide el arbol antes (1 nivel), luego esa, con la reserva del dia
        while m do
            -- baja por la cadena de requisitos (LISTA NEGRA pide PERFIL, que pide MANOS RAPIDAS)
            local x, antes = m, partida.faltaMejora(m)
            while type(antes) == "table" do x, antes = antes, partida.faltaMejora(antes) end
            if antes == "post" then break end
            -- SOLO_HASTA=2: no pasa de ese nivel
            if x == m and partida.nivelMejora(m.id) >= tonumber(os.getenv("SOLO_HASTA") or "99") then break end
            local c = partida.costeMejora(x)
            if not c or partida.dinero - c < GASTO or not partida.comprarMejora(x) then break end
        end
    end,
    -- NOVATO: abre en directo y vende repes; con los seguidores de la venta
    -- hace directos de venta; si se queda sin nada vende todo lo que no es 1ª ed
    novato = function()
        comprarTodo(function(x) return x.t.precio <= 300 end)
        venderEnDirecto()
        enDirecto = true
        abrirGuardados()
        enDirecto = false
        venderRepes(false)
        if partida.dinero < 200 and partida.sobresGuardados() == 0 then
            partida.venderLote({ todo = true, primeras = true, proteccion = "todo" })
        end
        -- hace caso al aviso de los 50 seguidores: compra VENTA EN DIRECTO
        local mv = mejoraPorId.venta
        if partida.canal.seguidores >= 50 and partida.costeMejora(mv) and partida.dinero >= partida.costeMejora(mv) then partida.comprarMejora(mv) end
        if CURIOSO then comprarMejoras(TODAS, 1) end
    end,
    -- NOVATO CURIOSO: el novato, que ademas compra la mas barata en cuanto sale el punto rojo
    novatoCurioso = function()
        CURIOSO = true
        ESTRATEGIAS.novato()
        CURIOSO = false
    end,
    -- LUDOPATA: cajas y sobres, todo abierto en directo, vende todo rapido
    ludopata = function()
        for _, x in ipairs(enTienda()) do
            while partida.comprarCaja(x.t) do end
        end
        comprarTodo()
        for _, t in ipairs(sobres.lista) do
            while partida.cajasDe(t.id) > 0 do partida.abrirCaja(t) partida.meterSobres(t.id, partida.cajaAbierta.quedan, partida.cajaAbierta.primera) partida.cajaAbierta = nil end
        end
        enDirecto = true
        abrirGuardados()
        enDirecto = false
        partida.venderLote({ todo = true, primeras = true, proteccion = "todo" })
        comprarMejoras({ suerte = true })
    end,
    -- ESPECULADOR: no abre; compra 1ª ed en tienda y sobres de reventa
    -- baratos, vende cerrados a x1,5
    especulador = function()
        comprarTodo(function(x) return x.primera end)
        for _, t in ipairs(sobres.lista) do
            for _, pr in ipairs({ true, false }) do
                local v = mercado.sellado(t, pr)
                if v and partida.sobres(t.id, pr) > 0 and v >= t.precio * 1.5 then partida.venderSobres(t, partida.sobres(t.id, pr), pr) end
                local c = mercado.compraReventa(t, pr)
                if c and c < t.precio * 0.9 then while partida.comprarReventa(t, pr) do end end
            end
        end
    end,
    -- compra 1ª ed y la guarda cerrada; vende cerrados cuando valen x2
    guardar = function()
        for _, x in ipairs(enTienda()) do
            if x.primera then
                local n = math.min(partida.maxCompra(x.t), 10)
                if n > 0 then partida.comprar(x.t, n) end
            end
        end
        for _, t in ipairs(sobres.lista) do
            local v = mercado.sellado(t, true)
            if v and partida.sobres(t.id, true) > 0 and v >= t.precio * 2 then partida.venderSobres(t, partida.sobres(t.id, true), true) end
        end
    end,
}

local function patrimonio()
    local s = 0
    for _, t in ipairs(sobres.lista) do
        s = s + (mercado.sellado(t, true) or t.precio) * partida.sobres(t.id, true) + (mercado.sellado(t, false) or t.precio) * partida.sobres(t.id, false)
    end
    return partida.dinero + partida.valorColeccion() + s
end

-- lo que no engana: dinero + sellado a lo que cuesta en tienda (sin coleccion ni precio de mercado)
local function real()
    local s = 0
    for _, t in ipairs(sobres.lista) do
        s = s + t.precio * partida.sobres(t.id)
        for _, prod in ipairs(productos.lista) do
            local n = partida.prodDe(prod.id, t.id)
            if n > 0 then s = s + n * (prod.sobres * t.precio * (prod.precio or 1) + (prod.extra or 0)) end
        end
    end
    return partida.dinero + s
end

-- ESCENARIOS=1: el bot meneses juega con la semilla 1 y guarda partidas de prueba
-- (escenarios.sh las copia a herramientas/escenarios/)
local function llenarSellado(sobresPorSet, prodsPorTipo)
    local dinero = partida.dinero
    partida.dinero = 1e9
    for _, x in ipairs(enTienda()) do
        if sobresPorSet > 0 then partida.meterSobres(x.t.id, sobresPorSet, false) end
        for _, prod in ipairs(mercado.productosDe(x.t, true)) do
            for _ = 1, prodsPorTipo do partida.comprarProd(prod, x.t) end
        end
    end
    partida.dinero = dinero
end

local ESCENARIOS = {
    { "dia20", 20, nil, 36 },
    { "armario_lleno", 20, function() llenarSellado(40, 3) end, 36 },
    { "directo_venta", 20, function()
        llenarSellado(0, 2)
        partida.canal.seguidores = math.max(partida.canal.seguidores, 120)
    end, 36 },
    { "dia300", 300, nil, 100 },
    { "master_set", 300, function()
        for _, l in ipairs({ mercado.cartasDe("s1"), mercado.fueraDe("s1") }) do
            for _, c in ipairs(l) do
                if not partida.inv[c.id] then partida.anadir(c.id, false) end
            end
        end
    end, 100 },
}

local function generarEscenarios()
    for _, e in ipairs(ESCENARIOS) do
        local nombre, dias, retocar, guarda = e[1], e[2], e[3], e[4]
        love.math.setRandomSeed(1)
        math.randomseed(1)
        VENTA, COSTE, seguidoresSueltos = 0, 0, 0
        partida.nueva()
        mercado.nuevo(1)
        for _ = 1, dias do
            abiertosHoy = 0
            ESTRATEGIAS.meneses()
            partida.pasarDia()
        end
        -- como un jugador que ya ha pasado el tutorial y lo tiene todo a la vista
        partida.tutorial = false
        partida.desbloqueos = { todo = true }
        partida.guia = { todo = true }
        -- el bot lo vende todo: al final abre unos sobres de cada set salido y se los queda
        for _, t in ipairs(sobres.lista) do
            for _, st in ipairs(mercado.setsSalidos()) do
                if st.id == t.set then
                    for _ = 1, guarda do abrir(t, false) end
                end
            end
        end
        if retocar then retocar() end
        love.filesystem.write("escenario_" .. nombre .. ".lua", partida.texto())
        print(string.format("%-14s dia %d  dinero %.0f€  coleccion %.0f€  seguidores %d", nombre, mercado.dia(), partida.dinero / 100, partida.valorColeccion() / 100, partida.canal.seguidores))
    end
end

-- MEDIR_SUERTE=1: valor medio del sobre de cada set sin suerte y con cada mejora de SUERTE al maximo
local function medirSuerte()
    local N = tonumber(os.getenv("N") or "20000")
    mercado.nuevo(1)
    local casos = { { "nada", {} }, { "segunda", { "segunda" } }, { "extra", { "extra" } }, { "godpack", { "godpack" } }, { "las3", { "segunda", "extra", "godpack" } } }
    for _, t in ipairs(sobres.lista) do
        do
            local l = string.format("%-10s precio %5.2f", t.id, t.precio / 100)
            local base
            for _, c in ipairs(casos) do
                partida.nueva()
                for _, id in ipairs(c[2]) do partida.mejoras[id] = #mejoraPorId[id].valores end
                partida.aplicarSuerte()
                love.math.setRandomSeed(7)
                local v = 0
                for _ = 1, N do
                    local defs = generador.sobre(t)
                    for _, d in ipairs(defs) do v = v + mercado.valorExacto(d.id, false) end
                end
                v = v / N
                base = base or v
                l = l .. string.format("  %s %.2f (%+.1f%%)", c[1], v / 100, (v / base - 1) * 100)
            end
            print(l)
        end
    end
end

function love.load()
    if os.getenv("MEDIR_SUERTE") then
        medirSuerte()
        love.event.quit()
        return
    end
    if os.getenv("ESCENARIOS") then
        generarEscenarios()
        love.event.quit()
        return
    end
    local nombres = { "nada", "abreRapido", "abreMovil", "directo", "lanzamiento", "guardar", "mixto", "vendeDirecto", "ludopata", "especulador", "novato", "novatoCurioso", "meneses", "sinMejoras", "rompeEconomia" }
    -- SOLO=directo ./bots.sh: solo esa estrategia
    if os.getenv("SOLO") then nombres = { os.getenv("SOLO") } end
    for _, nombre in ipairs(nombres) do
        -- DEMO=1: la demo corta en el dia 20
        local DIAS = os.getenv("DEMO") and 20 or 240
        local res = DIAS == 20 and { 5, 10, 20 } or { 5, 10, 20, 30, 60, 100, 240 }
        local suma = {}
        local seg, prop, abiertos, quiebras, diaQuiebra = 0, 0, 0, 0, 0
        local mejorasT = 0
        -- para RESUMEN: cuentas de la partida, dia del primer y ultimo nivel, niveles por tramo
        local cuentas, primerNivel, ultimoNivel, porTramo = {}, {}, {}, { 0, 0, 0 }
        -- MAX_MEJORA=aro o MAX_MEJORA=perfil,velocidad
        local maxMejoras = {}
        for id in (os.getenv("MAX_MEJORA") or ""):gmatch("[^,]+") do maxMejoras[#maxMejoras + 1] = mejoraPorId[id] end
        local maxMejora = maxMejoras[1] and { id = os.getenv("MAX_MEJORA") }
        local SEM = tonumber(os.getenv("SEMILLAS") or "6")
        -- CURVA=archivo: dinero + sellado a coste de cada dia (media), para ver cuando se paga una mejora
        local curva = {}
        for semilla = 1, SEM do
            love.math.setRandomSeed(semilla)
            VENTA, COSTE = 0, 0
            partida.nueva()
            mercado.nuevo(semilla)
            nuevasCuentas()
            -- MAX_MEJORA=aro: empieza con esa mejora al maximo (para medir lo que mueve)
            for _, m in ipairs(maxMejoras) do partida.mejoras[m.id] = #m.valores end
            partida.aplicarSuerte()
            local antes, prim, ulti = {}, {}, {}
            local roto = false
            for d = 1, DIAS do
                abiertosHoy = 0
                -- MANOS RAPIDAS: abres mas rapido, atiendes mas pedidos (pero cada sobre da menos, src/directo.lua)
                LIMITE = MINUTOS * RITMO * partida.efecto("velocidad")
                FACTOR = math.min(1, datosDirecto.ritmo.normal / (RITMO * partida.efecto("velocidad")))
                ESTRATEGIAS[nombre]()
                if os.getenv("TRAZA") and (os.getenv("TRAZA") == "todas" and d == 20 or semilla == 1 and (d % 10 == 0 or d < 10 and d % 2 == 0)) then
                    print(string.format("  dia %d: %.0f€ seguidores %d espectadores %.0f propinas %.0f€ venta directo %.0f€ (mercado %.0f€) abiertos %d", d, partida.dinero / 100, partida.canal.seguidores, directo.espectadoresBase(partida.canal.seguidores), partida.canal.propinas / 100, (VENTA or 0) / 100, (COSTE or 0) / 100, partida.abiertos))
                end
                if not roto and nombre ~= "nada" and partida.dinero < 200 and partida.sobresGuardados() == 0 then
                    roto = true
                    quiebras = quiebras + 1
                    diaQuiebra = diaQuiebra + d
                end
                for _, m in ipairs(datosMejoras) do
                    local n = partida.nivelMejora(m.id)
                    local sube = n - (antes[m.id] or 0)
                    if sube > 0 then
                        porTramo[d <= 20 and 1 or d <= 100 and 2 or 3] = porTramo[d <= 20 and 1 or d <= 100 and 2 or 3] + sube / SEM
                        prim[m.id] = prim[m.id] or d
                        if n >= #m.valores then ulti[m.id] = d end
                    end
                    antes[m.id] = n
                end
                partida.pasarDia()
                curva[d] = (curva[d] or 0) + real() / SEM / 100
                for k, dia in ipairs(res) do
                    if d == dia then
                        suma[k] = suma[k] or { 0, 0, 0, 0, 0 }
                        suma[k][5] = suma[k][5] + real() / SEM
                        suma[k][1] = suma[k][1] + partida.dinero / SEM
                        suma[k][2] = suma[k][2] + patrimonio() / SEM
                        suma[k][3] = suma[k][3] + partida.valorColeccion() / SEM
                        suma[k][4] = suma[k][4] + partida.abiertos / SEM
                    end
                end
            end
            seg = seg + partida.canal.seguidores / SEM
            prop = prop + partida.canal.propinas / SEM
            abiertos = abiertos + partida.abiertos / SEM
            for _, n in pairs(partida.mejoras) do mejorasT = mejorasT + n / SEM end
            -- lo que lleva del arbol de la demo (niveles de las que no son post)
            local hay, total = 0, 0
            for _, m in ipairs(datosMejoras) do
                if not m.post then hay, total = hay + partida.nivelMejora(m.id), total + #m.valores end
            end
            cuentas.arbol = (cuentas.arbol or 0) + hay / total / SEM
            for k, v in pairs(E) do cuentas[k] = (cuentas[k] or 0) + v / SEM end
            cuentas.seguidores = (cuentas.seguidores or 0) + partida.canal.seguidores / SEM
            cuentas.propinas = (cuentas.propinas or 0) + partida.canal.propinas / SEM
            for id, d in pairs(prim) do primerNivel[id] = primerNivel[id] or {} table.insert(primerNivel[id], d) end
            for id, d in pairs(ulti) do ultimoNivel[id] = ultimoNivel[id] or {} table.insert(ultimoNivel[id], d) end
        end
        if os.getenv("CURVA") then
            local f = io.open(os.getenv("CURVA"), "w")
            for d = 1, DIAS do f:write(string.format("%d %.2f\n", d, curva[d])) end
            f:close()
        end
        -- RESUMEN=1: dinero y patrimonio por dias, lo que mueve cada cosa y cuando compra cada mejora
        if os.getenv("RESUMEN") then
            local nombreLargo = nombre .. (os.getenv("SOLO_MEJORA") and nombre == "solo" and ("_" .. os.getenv("SOLO_MEJORA")) or "")
                .. (maxMejora and ("+max_" .. maxMejora.id) or "")
            local l = string.format("%-18s", nombreLargo)
            for k, dia in ipairs(res) do
                if dia ~= 5 and dia ~= 60 then
                    l = l .. string.format("  d%d %.0f/%.0f", dia, suma[k][1] / 100, suma[k][5] / 100)
                end
            end
            if quiebras > 0 then l = l .. string.format("  SIN BLANCA %d/%d (dia %d)", quiebras, SEM, diaQuiebra / quiebras) end
            l = l .. string.format("  arbol %.0f%%", cuentas.arbol * 100)
            print(l)
            print(string.format("%18s  valor/sobre %.2f  movil %.0f  venta directo %.0f (%d sobres)  propinas %.0f  seguidores %d  abiertos %d",
                "", cuentas.valorSobres / math.max(1, cuentas.sobres) / 100, cuentas.movil / 100, cuentas.ventaDirecto / 100,
                cuentas.vendidosDirecto, cuentas.propinas / 100, cuentas.seguidores, cuentas.sobres))
            if mejorasT > 0 then
                local function media(t) local x = 0 for _, v in ipairs(t) do x = x + v end return x / #t end
                local m = {}
                for _, md in ipairs(datosMejoras) do
                    if primerNivel[md.id] then
                        local u = ultimoNivel[md.id] and string.format("-%.0f", media(ultimoNivel[md.id])) or ""
                        m[#m + 1] = string.format("%s %.0f%s", md.id, media(primerNivel[md.id]), u)
                    end
                end
                print(string.format("%18s  niveles d1-20 %.0f, d21-100 %.0f, d101-240 %.0f | 1er nivel-max: %s", "",
                    porTramo[1], porTramo[2], porTramo[3], table.concat(m, ", ")))
            end
            goto siguiente
        end
        local linea = string.format("%-12s", nombre)
        for k, dia in ipairs(res) do linea = linea .. string.format("  d%d: %7.2f€ (total %8.2f€)", dia, suma[k][1] / 100, suma[k][2] / 100) end
        linea = linea .. string.format("  sobres %d", abiertos)
        if quiebras > 0 then linea = linea .. string.format(", sin blanca %d/" .. SEM .. " (dia %d)", quiebras, diaQuiebra / quiebras) end
        if mejorasT > 0 then linea = linea .. string.format(", niveles de mejora %.1f", mejorasT) end
        if nombre == "directo" or nombre == "vendeDirecto" or nombre == "ludopata" or nombre == "novato" or nombre == "meneses" then
            linea = linea .. string.format(", seguidores %d, propinas %.2f€", seg, prop / 100)
        end
        print(linea)
        ::siguiente::
    end
    love.event.quit()
end
