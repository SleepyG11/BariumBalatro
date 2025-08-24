function balatro_calc(obj)
	obj.alignment.type_list = {
		a = obj.alignment.type == "a",
		m = string.find(obj.alignment.type, "m"),
		c = string.find(obj.alignment.type, "c"),
		b = string.find(obj.alignment.type, "b"),
		t = string.find(obj.alignment.type, "t"),
		l = string.find(obj.alignment.type, "l"),
		r = string.find(obj.alignment.type, "r"),
		i = string.find(obj.alignment.type, "i"),
	}
end

function barium_calc(obj)
	local type = obj.alignment.type
	local t = {
		a = false,
		m = false,
		c = false,
		b = false,
		t = false,
		l = false,
		r = false,
		i = false,
	}
	for i = 1, #type do
		t[type:sub(i, i)] = true
	end
	t.a = type == "a"
	obj.alignment.type_list = t
end

function benchmark(name, obj)
	print("----------------")
	print("Test: " .. name)
	local loops = 3000000
	print(string.format("Iterations: %s", loops))
	local start_time = os.clock()
	for i = 1, loops do
		balatro_calc(obj)
	end
	local end_time = os.clock()
	print(string.format("Balatro - %.4f seconds", end_time - start_time))

	start_time = os.clock()
	for i = 1, loops do
		barium_calc(obj)
	end
	end_time = os.clock()
	print(string.format("Barium  - %.4f seconds", end_time - start_time))
end

function bootstrap()
	local obj_1 = {
		alignment = {
			type = "a",
			type_list = {},
		},
	}
	local obj_2 = {
		alignment = {
			type = "cmi",
			type_list = {},
		},
	}
	local obj_3 = {
		alignment = {
			type = "amcbtlri",
			type_list = {},
		},
	}
	benchmark("Single-symbol alignment: 'a'", obj_1)
	benchmark("Most common type of alignment: 'cmi'", obj_2)
	benchmark("All-in-one alignment: 'amcbtlri'", obj_3)
end

bootstrap()
