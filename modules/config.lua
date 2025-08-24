local default_config = {
	gc = {
		enabled = true,

		time_budget = 3e-4,
		memory_ceiling = 300,
	},

	fps_cap = 500,
	cleanup_dead_elements = true,
}

Barium.config = {
	default = Barium.utils.table_merge({}, default_config),
	current = {},

	save = function()
		if SMODS and SMODS.save_mod_config and Barium.current_mod then
			Barium.current_mod.config = Barium.config.current
			SMODS.save_mod_config(Barium.current_mod)
		else
			love.filesystem.createDirectory("config")
			local serialized = "return " .. Barium.utils.serialize(Barium.config.current)
			love.filesystem.write("config/Barium.jkr", serialized)
		end
	end,
	load = function()
		Barium.config.current = Barium.utils.table_merge({}, Barium.config.default)
		local lovely_mod_config = get_compressed("config/Barium.jkr")
		if lovely_mod_config then
			Barium.config.current = Barium.utils.table_merge(Barium.config.current, STR_UNPACK(lovely_mod_config))
		end
		Barium.cc = Barium.config.current
	end,

	save_event = nil,
	request_save = function()
		if Barium.config.save_event and not Barium.config.save_event.complete then
			Barium.config.save_event.time = G.TIMERS[Barium.config.save_event.timer]
		else
			local event = Event({
				no_delete = true,
				blocking = false,
				blockable = false,
				timer = "REAL",
				trigger = "after",
				delay = 1,
				func = function()
					Barium.config.save()
					return true
				end,
			})
			Barium.config.save_event = event
			G.E_MANAGER:add_event(event, "other", true)
		end
	end,
}

-- Shorthand for `Barium.config.current`
Barium.cc = Barium.config.current
Barium.config.load()

G.FPS_CAP = Barium.cc.fps_cap or G.FPS_CAP or 500
