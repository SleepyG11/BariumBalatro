function get_alignment_list(type)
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
	return t
end
