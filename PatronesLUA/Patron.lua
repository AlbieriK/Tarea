local Subject = {}
Subject.__index = Subject

function Subject.new()
    local self = setmetatable({}, Subject)
    self.observers = {}
    return self
end

function Subject:attach(observer)
    table.insert(self.observers, observer)
end

function Subject:detach(observer)
    for i, obs in ipairs(self.observers) do
        if obs == observer then
            table.remove(self.observers, i)
            break
        end
    end
end

function Subject:notify(value)
    for _, observer in ipairs(self.observers) do
        observer:update(value)
    end
end

function Subject:setState(value)
    self.state = value
    self:notify(value)
end

return Subject
