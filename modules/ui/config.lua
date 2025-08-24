function G.UIDEF.barium_settings()
	local values = setmetatable({}, {
		__index = function(t, key)
			if key == "time_budger_percent" then
				local fps = love.timer.getFPS()
				if fps == 0 then
					fps = 0.1
				end
				local frame_time = 1 / fps
				return string.format(
					"Collecting time budget: %.3f%% of frame",
					Barium.cc.gc.time_budget / frame_time * 100
				)
			elseif key == "gc" then
				return string.format("Memory: %0.1f MB", collectgarbage("count") / 1024)
			end
			return ""
		end,
	})

	return {
		n = G.UIT.ROOT,
		config = {
			colour = G.C.CLEAR,
		},
		nodes = {
			{
				n = G.UIT.C,
				config = {
					padding = 0.1,
					align = "cm",
				},
				nodes = {
					{
						n = G.UIT.R,
						config = {
							align = "cm",
						},
						nodes = {
							{
								n = G.UIT.T,
								config = {
									text = "Fps",
									scale = 0.45,
									colour = G.C.WHITE,
									shadow = true,
								},
							},
						},
					},
					{
						n = G.UIT.R,
						config = {
							align = "cm",
						},
						nodes = {
							create_slider({
								label = "Max FPS",
								w = 5,
								h = 0.4,
								ref_table = Barium.cc,
								ref_value = "fps_cap",
								min = 5,
								max = 1000,
								callback = "barium_set_fps_cap",
								label_scale = 0.3,
							}),
						},
					},
					{
						n = G.UIT.R,
					},
					{
						n = G.UIT.R,
						config = {
							align = "cm",
						},
						nodes = {
							{
								n = G.UIT.T,
								config = {
									text = "Garbage collector",
									scale = 0.45,
									colour = G.C.WHITE,
									shadow = true,
								},
							},
						},
					},
					{
						n = G.UIT.R,
						config = {
							align = "cm",
						},
						nodes = {
							create_slider({
								label = "Time budget (seconds)",
								w = 5,
								h = 0.4,
								ref_table = Barium.cc.gc,
								ref_value = "time_budget",
								min = 1e-5,
								max = 1e-2,
								callback = "barium_request_save",
								decimal_places = 5,
								label_scale = 0.3,
								text_scale = 0.25,
							}),
						},
					},
					{
						n = G.UIT.R,
						config = {
							align = "cm",
						},
						nodes = {
							create_slider({
								label = "Hard cleanup ceiling (MB)",
								w = 5,
								h = 0.4,
								ref_table = Barium.cc.gc,
								ref_value = "memory_ceiling",
								min = 50,
								max = 500,
								callback = "barium_request_save",
								label_scale = 0.3,
							}),
						},
					},
					{
						n = G.UIT.R,
						config = {
							align = "cm",
							minw = 7.5,
						},
						nodes = {
							{
								n = G.UIT.T,
								config = {
									ref_table = values,
									ref_value = "gc",
									scale = 0.3,
									colour = G.C.WHITE,
								},
							},
							{
								n = G.UIT.T,
								config = {
									text = " / ",
									scale = 0.3,
									colour = G.C.WHITE,
								},
							},
							{
								n = G.UIT.T,
								config = {
									ref_table = values,
									ref_value = "time_budger_percent",
									scale = 0.3,
									colour = G.C.WHITE,
								},
							},
						},
					},
					{
						n = G.UIT.R,
					},
					{
						n = G.UIT.R,
					},
					{
						n = G.UIT.R,
						config = {
							align = "cm",
						},
						nodes = {
							{
								n = G.UIT.T,
								config = {
									text = "UI optimizations",
									scale = 0.45,
									colour = G.C.WHITE,
									shadow = true,
								},
							},
						},
					},
					{
						n = G.UIT.R,
						config = { align = "cm" },
						nodes = {
							create_toggle({
								label = "Cleanup dead element",
								ref_table = Barium.cc,
								ref_value = "cleanup_dead_elements",
								callback = "barium_request_save",
								label_scale = 0.3,
								scale = 0.75,
							}),
						},
					},
				},
			},
		},
	}
end

function G.FUNCS.barium_set_fps_cap()
	G.FPS_CAP = Barium.cc.fps_cap or 500
	Barium.config.request_save()
end
function G.FUNCS.barium_request_save()
	Barium.config.request_save()
end
