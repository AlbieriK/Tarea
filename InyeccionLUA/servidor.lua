local PayPal  = require(script.PayPal)
local Tarjeta = require(script.Tarjeta)
local Caja    = require(script.Caja)

local cajaPayPal  = Caja:nueva(PayPal)
local cajaTarjeta = Caja:nueva(Tarjeta)

print(cajaPayPal:procesar(150))
print(cajaTarjeta:procesar(200))
