local Caja = {}
function Caja:nueva(metodoPago)
    local obj = { metodo = metodoPago } 
    setmetatable(obj, self)
    self.__index = self
    return obj
end

function Caja:procesar(cantidad)
    return self.metodo:pagar(cantidad)
end

return Caja
