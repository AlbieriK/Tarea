-- S: Responsabilidad única (Registro solo imprime)
Registro = {}

function Registro:registrar(msg)
    print("[REGISTRO]: " .. msg)
end


-- O, L, I
Pago = {}

function Pago:pagar(cantidad)
    error("Método abstracto: pagar() debe ser implementado")
end

PayPal = {}
setmetatable(PayPal, {__index = Pago})

function PayPal:pagar(cantidad)
    return "Pagando " .. cantidad .. " con PayPal"
end

Tarjeta = {}
setmetatable(Tarjeta, {__index = Pago})

function Tarjeta:pagar(cantidad)
    return "Pagando " .. cantidad .. " con Tarjeta"
end

-- D
Caja = {}

function Caja:nueva(metodoPago)
    local obj = { metodo = metodoPago }
    setmetatable(obj, self)
    self.__index = self
    return obj
end

function Caja:procesar(cantidad)
    return self.metodo:pagar(cantidad)
end
local registro = Registro
local caja = Caja:nueva(PayPal)

registro:registrar(caja:procesar(100))
