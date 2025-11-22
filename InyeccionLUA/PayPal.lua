local Pago = require(script.Parent.Pago)

local PayPal = {}
setmetatable(PayPal, {__index = Pago})

function PayPal:pagar(cantidad)
    return "Pagando " .. cantidad .. " con PayPal"
end

return PayPal
