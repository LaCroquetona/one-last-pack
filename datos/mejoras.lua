-- Mejoras: arbol de la app MEJORAS del movil. Todo con dinero.
-- valores: lo que da cada nivel; nada: lo que hay sin la mejora; coste: el
-- primer nivel, en centimos; multiplica: cuanto mas caro es cada nivel
-- formato: como se ensena el efecto (src/movil.lua); base: lo que se suma al
-- ensenarlo (formatos "dia" y "pedidos")
-- Arbol: padre: hace falta 1 nivel suyo (nil: sale del centro); pide: ademas
-- 1 nivel de otra rama (nodo punteado y "ANTES: ..." en la ficha); rombo:
-- mejora especial; post: fuera de la demo (se ve apagada, aun no se compra);
-- pos: sitio en el arbol respecto al centro, a zoom 1
local function niveles(desde, paso, n)
    local v = {}
    for k = 1, n do v[k] = math.floor((desde + paso * (k - 1)) * 1000 + 0.5) / 1000 end
    return v
end

local SI = { [0] = "NO", "SÍ" }

-- las de despues de la demo: se dibujan apagadas
local function post(id, grupo, nombre, texto, padre, x, y, rombo)
    return { id = id, grupo = grupo, nombre = nombre, texto = texto, valores = { 1 }, nada = 0, formato = "nombres",
             nombres = SI, coste = 100000, multiplica = 1, padre = padre, rombo = rombo, post = true, pos = { x, y } }
end

local lista = {
    -- SUERTE
    { id = "piedad", grupo = "suerte", nombre = "PIEDAD CORTA", texto = "Te aseguran una holo o mejor con menos sobres seguidos sin ninguna",
      valores = { 1, 2, 3, 4, 5 }, nada = 0, formato = "piedad", coste = 1000, multiplica = 2.27, pos = { 0, -55 } },
    { id = "segunda", grupo = "suerte", nombre = "SEGUNDA OPORTUNIDAD", texto = "El hueco de rara o mejor se tira dos veces y te quedas la mejor",
      valores = niveles(0.032, 0.032, 5), nada = 0, formato = "porcentaje", coste = 1200, multiplica = 2.32, padre = "piedad", pos = { -46, -104 } },
    { id = "extra", grupo = "suerte", nombre = "CARTA EXTRA", texto = "Probabilidad de que el sobre traiga una carta más",
      valores = niveles(0.09, 0.09, 5), nada = 0, formato = "porcentaje", coste = 1200, multiplica = 2.32, padre = "piedad", pos = { 44, -108 } },
    { id = "godpack", grupo = "suerte", nombre = "IMÁN DE GOD PACKS", texto = "Multiplica la probabilidad de que salga un god pack",
      valores = niveles(1.24, 0.24, 5), nada = 1, formato = "veces", coste = 450, multiplica = 1.9, padre = "extra", post = true, pos = { 56, -162 } },
    post("amuleto", "suerte", "AMULETO ALT", "Salen más cartas ALT", "godpack", 66, -214, true),

    -- VENTA
    { id = "comision", grupo = "venta", nombre = "CUENTA PRO", texto = "La app de ventas se queda menos de cada venta del móvil",
      valores = niveles(0.01, 0.01, 5), nada = 0, formato = "comision", coste = 50, multiplica = 4.13, pos = { 70, -40 } },
    post("analista", "venta", "ANALISTA", "Te avisa un día antes de que una carta vaya a cambiar de precio", "comision", 120, -86, true),
    { id = "regateo", grupo = "venta", nombre = "BUENA REPUTACIÓN", texto = "Llegan más ofertas altas por lo que vendes en el móvil",
      valores = { 2.6, 2.2, 1.85, 1.55, 1.3 }, nada = 3, formato = "curva", coste = 150, multiplica = 2.89, pos = { 134, -38 } },
    post("alertas", "venta", "ALERTAS DE PRECIO", "Te avisa si una carta tuya sube o baja de precio", "regateo", 190, -62, true),

    -- DIRECTO
    { id = "micro", grupo = "directo", nombre = "MICRO DE ESTUDIO", texto = "El chat te da propinas más a menudo",
      valores = niveles(1.12, 0.12, 10), nada = 1, formato = "veces", coste = 100, multiplica = 1.93, pos = { 74, 12 } },
    { id = "aro", grupo = "directo", nombre = "ARO DE LUZ", texto = "Las peticiones pagan más y en la venta de sobres el chat paga más margen",
      valores = niveles(1.12, 0.12, 10), nada = 1, formato = "veces", coste = 100, multiplica = 1.93, padre = "micro", pos = { 134, 4 } },
    post("clip", "directo", "CLIP VIRAL", "Lo bueno que sacas en directo se hace viral", "aro", 194, -8, true),
    post("sincortar", "directo", "MÓVIL SIN CORTAR", "Usas el móvil sin cortar el directo", "micro", 136, 48),
    { id = "camara", grupo = "directo", nombre = "CÁMARA HD", texto = "Ganas más seguidores en cada directo",
      valores = niveles(1.05, 0.05, 10), nada = 1, formato = "veces", coste = 500, multiplica = 1.55, padre = "sincortar", post = true, pos = { 186, 68 } },
    post("subastas", "directo", "SUBASTAS", "Directos de subastas", "camara", 234, 90, true),
    { id = "venta", grupo = "directo", nombre = "VENTA EN DIRECTO", texto = "Vende sobres a tu chat en directo: te los compran y los abres tú",
      valores = { 1 }, nada = 0, formato = "nombres", nombres = SI, coste = 250, multiplica = 1, rombo = true, pos = { 52, 64 } },
    { id = "perfil", grupo = "directo", nombre = "TIENDA EN EL PERFIL", texto = "En la venta en directo llegan más compradores: abre más rápido para atenderlos",
      valores = niveles(1.08, 0.08, 10), nada = 1, formato = "veces", coste = 200, multiplica = 1.84, padre = "venta", pide = "velocidad", pos = { 104, 112 } },
    { id = "rechazar", grupo = "directo", nombre = "LISTA NEGRA", texto = "En la venta en directo puedes rechazar una compra concreta (con la X)",
      valores = { 1 }, nada = 0, formato = "nombres", nombres = SI, coste = 1500, multiplica = 1, padre = "perfil", rombo = true, pos = { 166, 118 } },
    { id = "vender_caja", grupo = "directo", nombre = "VENDER CAJAS", texto = "En la venta en directo te piden cajas enteras, y más a menudo con cada nivel",
      valores = { 1, 1.5, 2, 2.5, 3 }, nada = 0, formato = "veces", coste = 750, multiplica = 2.54, padre = "perfil", pide = "distribuidor", pos = { 84, 170 } },
    { id = "vender_blister", grupo = "directo", nombre = "VENDER BLÍSTER", texto = "En la venta en directo te piden blísteres enteros, y más a menudo con cada nivel",
      valores = { 1, 1.5, 2, 2.5, 3 }, nada = 0, formato = "veces", coste = 600, multiplica = 2.66, padre = "perfil", pide = "blister", pos = { 128, 196 } },
    { id = "vender_tin", grupo = "directo", nombre = "VENDER TIN", texto = "En la venta en directo te piden tins enteros, y más a menudo con cada nivel",
      valores = { 1, 1.5, 2, 2.5, 3 }, nada = 0, formato = "veces", coste = 900, multiplica = 2.57, padre = "perfil", pide = "tin", pos = { 170, 170 } },
    post("vender_etb", "directo", "VENDER ETB", "En la venta en directo te piden ETB enteras", "perfil", 196, 214),

    -- TIENDA
    { id = "proveedor", grupo = "tienda", nombre = "PROVEEDOR", texto = "Llegan más sobres de cada set a la tienda cada día. Sirve los días de salida de un set y cuando la tienda se te queda corta",
      valores = { 3, 6, 9, 12 }, nada = 0, formato = "stock", coste = 150, multiplica = 2.72, pos = { -26, 68 } },
    { id = "autofundas", grupo = "tienda", nombre = "SERVICIO DE FUNDAS", texto = "Las cartas buenas te llegan protegidas solas (eliges la rareza en el armario)",
      valores = { 1, 2 }, nada = 0, formato = "nombres", nombres = { [0] = "NO", "FUNDAS", "FUNDAS Y TOPS" }, coste = 800, multiplica = 5.01,
      padre = "proveedor", rombo = true, pos = { -92, 54 } },
    { id = "mayorista", grupo = "tienda", nombre = "MAYORISTA", texto = "Sobres y cajas de la tienda más baratos",
      valores = niveles(0.008, 0.008, 10), nada = 0, formato = "rebaja", coste = 200, multiplica = 1.91, padre = "proveedor", pos = { -94, 102 } },
    post("descuento", "tienda", "DESCUENTO PRODUCTOS", "Tins, ETB y cajas más baratos", "mayorista", -142, 130, true),
    { id = "cupo", grupo = "tienda", nombre = "CUPO POR PRODUCTO", texto = "La tienda te guarda productos sellados aparte de los sobres",
      valores = { 1 }, nada = 0, formato = "nombres", nombres = SI, coste = 500, multiplica = 1, rombo = true, pos = { -36, 136 } },
    post("etb", "tienda", "ETB", "Llegan más ETB a la tienda", "cupo", -80, 180),
    { id = "tin", grupo = "tienda", nombre = "TIN", texto = "Llegan tins a la tienda",
      valores = { 1 }, nada = 0, formato = "dia", base = 0, coste = 800, multiplica = 1, padre = "cupo", pos = { -44, 194 } },
    { id = "blister", grupo = "tienda", nombre = "BLÍSTER", texto = "Llegan más blísteres a la tienda",
      valores = { 1 }, nada = 0, formato = "dia", base = 2, coste = 600, multiplica = 1, padre = "cupo", pos = { -8, 184 } },
    { id = "distribuidor", grupo = "tienda", nombre = "DISTRIBUIDOR DE CAJAS", texto = "Llegan cajas de 36 sobres a la tienda, más con cada nivel",
      valores = { 1, 2, 3, 4 }, nada = 0, formato = "dia", base = 0, coste = 1250, multiplica = 2.33, rombo = true, pos = { 28, 128 } },
    post("reserva", "tienda", "RESERVA DE LANZAMIENTO", "Sin recorte de stock los primeros días de un set", "distribuidor", 40, 186, true),
    post("cases", "tienda", "CASES", "Cases de cajas", "reserva", 48, 236, true),

    -- MESA
    { id = "velocidad", grupo = "mesa", nombre = "MANOS RÁPIDAS", texto = "Abres los sobres más rápido (lo cambias en la mesa con el botón de la velocidad)",
      valores = { 1.25, 1.5, 1.75, 2, 2.5, 3 }, nada = 1, formato = "veces", coste = 400, multiplica = 2.42, pos = { -74, -12 } },
    { id = "pedidos", grupo = "mesa", nombre = "MÁS PEDIDOS", texto = "En la venta en directo caben más compradores a la vez",
      valores = { 1, 2 }, nada = 0, formato = "pedidos", base = 3, coste = 1500, multiplica = 3.03, padre = "velocidad", pos = { -126, 16 } },
    post("abrir_varios", "mesa", "ABRIR 2-4 SOBRES", "Abres varios sobres a la vez", "velocidad", -126, -50, true),
    post("un_clic", "mesa", "CAJA O ETB DE UN CLIC", "Abres una caja o una ETB entera de un clic", "abrir_varios", -178, -84, true),
}

-- nombres cortos para el arbol (debajo de cada nodo)
local CORTOS = { segunda = "SEGUNDA OPORT.", godpack = "IMÁN GOD PACKS", regateo = "BUENA REPUT.", micro = "MICRO",
    perfil = "TIENDA EN PERFIL", autofundas = "SERVICIO FUNDAS", descuento = "DESCUENTO", distribuidor = "DISTRIBUIDOR CAJAS",
    reserva = "RESERVA LANZAM.", un_clic = "CAJA/ETB 1 CLIC" }
for _, m in ipairs(lista) do m.corto = CORTOS[m.id] end

return lista
