-- Formas pixeladas: filas de rectangulos de 1 px de arte. lg.polygon se
-- dibuja a la resolucion de la pantalla y sale suave al escalar; esto sale
-- con el mismo tamano de pixel que el resto del sprite.
local pixel = {}
local lg = love.graphics

local function mitad(rx, ry, i)
    return math.max(1, math.floor(rx * (i + 1) / ry + 0.5))
end

-- rombo relleno centrado en (cx, cy): rx a cada lado y ry arriba y abajo
-- (ocupa lo mismo que el polygon cx-rx..cx+rx, cy-ry..cy+ry)
function pixel.rombo(cx, cy, rx, ry)
    ry = ry or rx
    cx, cy = math.floor(cx + 0.5), math.floor(cy + 0.5)
    if rx < 1 or ry < 1 then
        lg.rectangle("fill", cx - 1, cy - 1, 2, 2)
        return
    end
    for i = 0, ry - 1 do
        local h = mitad(rx, ry, i)
        lg.rectangle("fill", cx - h, cy - ry + i, 2 * h, 1)
        lg.rectangle("fill", cx - h, cy + ry - 1 - i, 2 * h, 1)
    end
end

-- solo el borde, de 1 px, sin huecos entre filas
function pixel.romboLinea(cx, cy, rx, ry)
    ry = ry or rx
    cx, cy = math.floor(cx + 0.5), math.floor(cy + 0.5)
    local antes = 0
    for i = 0, ry - 1 do
        local h = mitad(rx, ry, i)
        local w = math.max(1, h - antes)
        for _, y in ipairs({ cy - ry + i, cy + ry - 1 - i }) do
            lg.rectangle("fill", cx - h, y, w, 1)
            lg.rectangle("fill", cx + h - w, y, w, 1)
        end
        antes = h
    end
end

return pixel
