DatabaseConnection = {
	connection = nil
}

function DatabaseConnection:new()
	if not self.instance then
		self.instance = {
			connection = "Conexión exitosa"
		}
		setmetatable(self.instance, self)
		self.__index = self
	end
	return self.instance
end

local db1 = DatabaseConnection:new()
local db2 = DatabaseConnection:new()

print(db1.connection)

--Lo hice en lua porque fue mi primer lenguaje de programacion