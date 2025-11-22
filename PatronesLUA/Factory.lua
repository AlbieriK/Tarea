local Dog = {}
function Dog:speak()
	return "Guau"
end

local Cat = {}
function Cat:speak()
	return "Miau"
end

local AnimalFactory = {}

function AnimalFactory.create(tipo)
	if tipo == "perro" then
		return Dog
	elseif tipo == "gato" then
		return Cat
	end
end

return AnimalFactory
