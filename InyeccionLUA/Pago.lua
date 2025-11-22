-- Interfaz
local Pago = {}

function Pago:pagar(cantidad)
    error("Metodo abstracto: pagar() debe ser implementado")
end

return Pago
