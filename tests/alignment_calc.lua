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

function benchmark_function(name, func, iterations, cycles)
	cycles = cycles or 3

	local times = {}
	local times_sum = 0
	for i = 1, 3 do
		local start_time = os.clock()
		for j = 1, iterations do
			func()
		end
		local end_time = os.clock()
		times_sum = times_sum + end_time - start_time
		table.insert(times, end_time - start_time)
	end

	local min_time = math.min(unpack(times))
	local max_time = math.max(unpack(times))
	print(string.format("%s - min: %.4f | max: %.4f | average: %.4f", name, min_time, max_time, times_sum / #times))
end

function benchmark(name, obj, iterations, cycles)
	print("----------------")
	print("Test: " .. name)
	iterations = iterations or 3000000
	print(string.format("Cycles: %s", cycles))
	print(string.format("Iterations: %s", iterations))

	benchmark_function("Balatro", function()
		balatro_calc(obj)
	end, iterations, cycles)
	benchmark_function("Barium ", function()
		barium_calc(obj)
	end, iterations, cycles)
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
	print("")
	print("Balatro alignment resolving benchmark")
	benchmark("Single-symbol alignment: 'a'", obj_1, 1000000, 5)
	benchmark("Most common type of alignment: 'cmi'", obj_2, 1000000, 5)
	benchmark("Inpractical case: all-in-one alignment: 'amcbtlri'", obj_3, 1000000, 5)
end

bootstrap()
