local Observer = {}
Observer.__index = Observer

function Observer.new(name)
    local self = setmetatable({}, Observer)
    self.name = name
    return self
end

function Observer:update(value)
    print(self.name .. " hubo un cambio en:", value)
end

return Observer
