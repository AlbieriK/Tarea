local Pago = require(script.Parent.Pago)
local Tarjeta = {}
setmetatable(Tarjeta, {__index = Pago})

function Tarjeta:pagar(cantidad)
    return "Pagando " .. cantidad .. " con Tarjeta"
end

return Tarjeta
