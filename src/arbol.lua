-- Arbol de mejoras (app MEJORAS del movil): se arrastra, se hace zoom
-- (rueda, pellizco y botones - +) y al tocar un nodo sale su ficha abajo.
-- Los nodos y sus caminos estan en datos/mejoras.lua
local p = require "datos.paleta"
local datosMejoras = require "datos.mejoras"
local datosMercado = require "datos.mercado"
local partida = require "src.partida"
local fuentes = require "src.fuentes"
local ui = require "src.ui"

local lg = love.graphics

local arbol = {}

local RAMA = { suerte = "SUERTE", venta = "VENTA", directo = "DIRECTO", tienda = "TIENDA", mesa = "MESA" }
local COLOR = { suerte = p.lima, venta = p.amarillo, directo = p.naranja, tienda = p.celeste, mesa = p.violeta }
local Z_MAX, Z_NOMBRES = 1.6, 0.75
local R_NODO, R_CENTRO = 6, 10
local FICHA = 74

local porId = {}
for _, m in ipairs(datosMejoras) do porId[m.id] = m end

-- lo que ocupa el arbol entero (con sitio para los nombres)
local caja = { x1 = 0, y1 = 0, x2 = 0, y2 = 0 }
for _, m in ipairs(datosMejoras) do
    caja.x1, caja.x2 = math.min(caja.x1, m.pos[1] - 40), math.max(caja.x2, m.pos[1] + 40)
    caja.y1, caja.y2 = math.min(caja.y1, m.pos[2] - 12), math.max(caja.y2, m.pos[2] + 16)
end

local cam = { x = 0, y = 0, z = 1 }
local sel
-- dy: lo que baja el movil al guardarse (el recorte no se traslada)
local area = { x = 0, y = 0, w = 1, h = 1, dy = 0 }
local pellizco

local function zMin()
    return math.min(area.w / (caja.x2 - caja.x1), area.h / (caja.y2 - caja.y1))
end

local function limitar()
    cam.z = math.max(zMin(), math.min(Z_MAX, cam.z))
    cam.x = math.max(caja.x1, math.min(caja.x2, cam.x))
    cam.y = math.max(caja.y1, math.min(caja.y2, cam.y))
end

-- la mejora con la ficha abierta (nil: ninguna)
function arbol.seleccion()
    return sel
end

function arbol.centrar()
    cam.x, cam.y, cam.z = 0, 0, 1
    sel = nil
end

local function aPantalla(x, y)
    return math.floor(area.x + area.w / 2 + (x - cam.x) * cam.z + 0.5), math.floor(area.y + area.h / 2 + (y - cam.y) * cam.z + 0.5)
end

-- efecto de una mejora para la ficha
local function decimal(v)
    return (string.format("%.2f", v):gsub("0+$", ""):gsub("%.$", ""):gsub("%.", ","))
end

function arbol.efecto(m, v)
    if m.formato == "veces" then return v == 0 and "NO" or "X" .. decimal(v) end
    if m.formato == "piedad" then return v == 0 and "NO" or "-" .. v .. " SOBRES" end
    if m.formato == "dia" then return (m.base + v) .. "/DÍA" end
    if m.formato == "pedidos" then return (m.base + v) .. " A LA VEZ" end
    if m.formato == "comision" then return decimal((datosMercado.comision - v) * 100) .. "%" end
    -- curva: probabilidad de que una oferta sea de un 20% o mas sobre el valor
    if m.formato == "curva" then return math.floor((1 - 0.5 ^ (1 / v)) * 100 + 0.5) .. "%" end
    if m.formato == "rebaja" then return (v > 0 and "-" or "") .. decimal(v * 100) .. "%" end
    if m.formato == "stock" then return "+" .. v .. "/DÍA" end
    if m.formato == "nombres" then return m.nombres[v] end
    return math.floor(v * 100 + 0.5) .. "%"
end

-- se puede comprar el siguiente nivel ahora mismo
local function alcanza(m)
    local c = partida.costeMejora(m)
    return c and not partida.faltaMejora(m) and partida.dinero >= c
end

-- hay algo que comprar (punto rojo del icono MEJORAS)
function arbol.hayAlgo()
    for _, m in ipairs(datosMejoras) do
        if alcanza(m) then return true end
    end
    return false
end

-- figuras de los nodos

-- recorte dentro de la zona de la app (lg.setScissor de main.lua ya escala;
-- intersectScissor no, por eso se cruza aqui a mano)
local function recortar(x, y, w, h)
    local x1, y1 = math.max(x, area.x), math.max(y, area.y)
    local x2, y2 = math.min(x + w, area.x + area.w), math.min(y + h, area.y + area.h)
    lg.setScissor(x1, y1 + area.dy, math.max(0, x2 - x1), math.max(0, y2 - y1))
end

local function forma(modo, m, x, y, r)
    if m.rombo then
        lg.polygon(modo, x, y - r - 1, x + r + 1, y, x, y + r + 1, x - r - 1, y)
    else
        lg.circle(modo, x, y, r)
    end
end

local function punteado(x, y, r)
    for k = 0, 11 do
        local a = k / 12 * math.pi * 2
        lg.rectangle("fill", math.floor(x + math.cos(a) * r), math.floor(y + math.sin(a) * r), 1, 1)
    end
end

local function candado(x, y)
    lg.setColor(p.gris)
    lg.rectangle("line", x - 1.5, y - 3.5, 3, 3)
    lg.rectangle("fill", x - 2, y - 1, 5, 3)
end

local function nodo(m, x, y, r)
    local color = COLOR[m.grupo]
    local n = partida.nivelMejora(m.id)
    local falta = partida.faltaMejora(m)
    lg.setColor(p.negro)
    forma("fill", m, x, y, r)
    if m.post then
        lg.setColor(p.grisosc)
        forma("line", m, x, y, r)
        if r >= 4 then candado(x, y + 1) end
        return
    end
    if falta then
        lg.setColor(p.gris)
        punteado(x, y, r)
        return
    end
    -- se llena de abajo arriba segun nivel/maximo
    if n > 0 then
        local alto = math.ceil((2 * r + 2) * n / #m.valores)
        recortar(x - r - 1, y + r + 1 - alto, 2 * r + 3, alto)
        lg.setColor(color)
        forma("fill", m, x, y, r)
        recortar(area.x, area.y, area.w, area.h)
    end
    lg.setColor(n >= #m.valores and p.blanco or color)
    forma("line", m, x, y, r)
    if alcanza(m) then
        lg.setColor(p.rojo)
        lg.rectangle("fill", x + r - 1, y - r - 1, 3, 3)
    end
end

local function nombre(m, x, y, r)
    local t = m.corto or m.nombre
    local w = fuentes.ancho(t)
    lg.setColor(p.negro)
    lg.rectangle("fill", x - math.floor(w / 2) - 1, y + r + 2, w + 2, 7)
    local color = m.post and p.gris or (partida.faltaMejora(m) and p.gris or COLOR[m.grupo])
    fuentes.texto(t, x - math.floor(w / 2), y + r + 3, 1, color)
end

-- ficha de la mejora tocada, abajo
-- alto de la ficha: crece con el texto (en el movil la letra es mas grande)
local function altoFicha(w)
    local m = porId[sel]
    if not m then return 0 end
    local _, lineas = fuentes.envolver(m.texto, w - 10)
    local L = fuentes.linea()
    local alto = 16 + #lineas * L + 22
    if not m.post then alto = alto + 8 + L end
    if not m.post and partida.faltaMejora(m) then alto = alto + L + 2 end
    return math.max(FICHA, alto)
end

local function ficha(x, y, w, alto)
    local m = porId[sel]
    local color = COLOR[m.grupo]
    lg.setColor(p.negro)
    lg.rectangle("fill", x, y, w, alto)
    lg.setColor(color)
    lg.rectangle("fill", x, y, w, 1)
    ui.zona("m_arb_ficha", x, y, w, alto)
    fuentes.texto(m.nombre, x + 5, y + 5, 1, color)
    local encima = ui.encima == "m_arb_cerrar"
    fuentes.texto("X", x, y + 5, 1, encima and p.blanco or p.grisclaro, "right", w - 6)
    ui.zona("m_arb_cerrar", x + w - 16, y, 16, 14)
    local _, lineas = fuentes.envolver(m.texto, w - 10)
    fuentes.parrafo(m.texto, x + 5, y + 14, p.grisclaro, w - 10)
    local py = y + 16 + #lineas * fuentes.linea()
    local n = partida.nivelMejora(m.id)
    local falta = partida.faltaMejora(m)
    if not m.post then
        local paso = math.min(10, math.floor((w - 12) / #m.valores))
        for k = 1, #m.valores do
            lg.setColor(k <= n and color or p.grisosc)
            lg.rectangle("fill", x + 5 + (k - 1) * paso, py, paso - 2, 4)
        end
        local cad = "AHORA " .. arbol.efecto(m, partida.efecto(m.id))
        if m.valores[n + 1] then cad = cad .. " > " .. arbol.efecto(m, m.valores[n + 1]) end
        fuentes.texto(cad, x + 5, py + 8, 1, p.cian)
        py = py + 10 + fuentes.linea()
    end
    local by = y + alto - 18
    if m.post then
        fuentes.texto("EN LA VERSIÓN COMPLETA", x + 5, by + 4, 1, p.gris)
    elseif falta then
        -- si es de otra rama, se dice cual
        local cad = "ANTES: " .. (falta.corto or falta.nombre)
        if falta.grupo ~= m.grupo then cad = cad .. " EN LA RAMA " .. RAMA[falta.grupo] end
        fuentes.texto(cad, x + 5, py, 1, p.amarillo)
        ui.boton("m_arb_nada", "BLOQUEADA", x + w - 64, by, 60, 14, p.grisosc, false)
    else
        local coste = partida.costeMejora(m)
        if coste then
            ui.boton("m_arb_comprar", ui.dinero(coste), x + w - 64, by, 60, 14, p.verde, partida.dinero >= coste)
        else
            fuentes.texto("AL MÁXIMO", x, by + 4, 1, p.amarillo, "right", w - 8)
        end
    end
end

-- x, y, w, h: la zona de la app (bajo la cabecera)
function arbol.dibujar(x, y, w, h, dy)
    area = { x = x, y = y, w = w, h = h, dy = dy or 0 }
    limitar()
    ui.recorte = { x = x, y = y, w = w, h = h }
    recortar(x, y, w, h)
    lg.setLineStyle("rough")
    lg.setLineWidth(1)
    -- lineas: del color de la rama si su padre tiene nivel
    for _, m in ipairs(datosMejoras) do
        local px, py = 0, 0
        if m.padre then px, py = porId[m.padre].pos[1], porId[m.padre].pos[2] end
        local abierta = not m.padre or partida.nivelMejora(m.padre) >= 1
        lg.setColor(m.post and p.grisosc or (abierta and COLOR[m.grupo] or p.gris))
        local ax, ay = aPantalla(px, py)
        local bx, by = aPantalla(m.pos[1], m.pos[2])
        lg.line(ax + 0.5, ay + 0.5, bx + 0.5, by + 0.5)
    end
    -- centro: TU CANAL
    local cx, cy = aPantalla(0, 0)
    local rc = math.max(4, math.floor(R_CENTRO * cam.z + 0.5))
    lg.setColor(p.amarillo)
    lg.circle("fill", cx, cy, rc + 1)
    lg.setColor(p.blanco)
    lg.circle("fill", cx, cy, rc - 1)
    -- nodos y nombres (con poco zoom, sin nombres)
    local r = math.max(3, math.floor(R_NODO * cam.z + 0.5))
    local toque = ui.tactil and 8 or 6
    for _, m in ipairs(datosMejoras) do
        local nx, ny = aPantalla(m.pos[1], m.pos[2])
        nodo(m, nx, ny, r)
        if sel == m.id then
            lg.setColor(p.blanco)
            lg.rectangle("line", nx - r - 3.5, ny - r - 3.5, 2 * r + 8, 2 * r + 8)
        end
        local t = math.max(toque, r + 2)
        ui.zona("m_arb_n_" .. m.id, nx - t, ny - t, 2 * t, 2 * t)
    end
    if cam.z >= Z_NOMBRES then
        for _, m in ipairs(datosMejoras) do
            local nx, ny = aPantalla(m.pos[1], m.pos[2])
            nombre(m, nx, ny, r)
        end
        local t = "TU CANAL"
        fuentes.texto(t, cx - math.floor(fuentes.ancho(t) / 2), cy + rc + 4, 1, p.blanco)
    end
    local alto = sel and altoFicha(w) or 0
    local fy = y + h - alto
    -- botones de zoom (con la ficha abierta no salen, como en la maqueta)
    if not sel then
        ui.boton("m_arb_menos", "-", x + w - 34, fy - 18, 14, 14, p.grisosc)
        ui.boton("m_arb_mas", "+", x + w - 18, fy - 18, 14, 14, p.grisosc)
    end
    if sel then ficha(x, fy, w, alto) end
    lg.setScissor()
    ui.recorte = nil
end

-- zoom hacia un punto de la pantalla (que se quede donde esta)
local function zoomEn(z, fx, fy)
    fx, fy = fx or area.x + area.w / 2, fy or area.y + area.h / 2
    local wx = cam.x + (fx - area.x - area.w / 2) / cam.z
    local wy = cam.y + (fy - area.y - area.h / 2) / cam.z
    cam.z = math.max(zMin(), math.min(Z_MAX, z))
    cam.x = wx - (fx - area.x - area.w / 2) / cam.z
    cam.y = wy - (fy - area.y - area.h / 2) / cam.z
    limitar()
end

function arbol.rueda(dy, mx, my)
    zoomEn(cam.z * (dy > 0 and 1.15 or 1 / 1.15), mx, my)
end

-- arrastrar: dx, dy desde donde se empezo (con la camara de entonces)
function arbol.empezar()
    return { x = cam.x, y = cam.y }
end

function arbol.mover(desde, dx, dy)
    cam.x, cam.y = desde.x - dx / cam.z, desde.y - dy / cam.z
    limitar()
end

-- pellizco: d, distancia entre los dos dedos (nil al soltar); fx, fy: su centro
function arbol.pellizco(d, fx, fy)
    if not d then pellizco = nil return end
    if not pellizco then pellizco = { d = d, z = cam.z } return end
    zoomEn(pellizco.z * d / pellizco.d, fx, fy)
end

function arbol.click(id)
    if id == "m_arb_mas" then zoomEn(cam.z * 1.3)
    elseif id == "m_arb_menos" then zoomEn(cam.z / 1.3)
    elseif id == "m_arb_cerrar" then sel = nil
    elseif id == "m_arb_comprar" then
        local m = porId[sel]
        if m then return partida.comprarMejora(m) end
    elseif id and id:match("^m_arb_n_") then
        local nid = id:sub(9)
        sel = sel ~= nid and nid or nil
        -- que la ficha no tape el nodo tocado: el arbol sube lo justo
        local m = porId[nid]
        if sel and m then
            local _, ny = aPantalla(m.pos[1], m.pos[2])
            local tope = area.y + area.h - altoFicha(area.w) - 20
            if ny > tope then
                cam.y = cam.y + (ny - tope) / cam.z
                limitar()
            end
        end
    elseif not id then
        sel = nil
    end
end

return arbol
