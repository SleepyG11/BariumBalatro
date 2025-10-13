local function cleanup_dead_elements(ref_table, ref_key)
	local target = ref_table[ref_key]
	if not target then
		return
	end
	local new_values = setmetatable({}, {
		__mode = "v",
	})
	for k, v in pairs(target) do
		if not v.REMOVED and not v.removed then
			new_values[#new_values + 1] = v
		end
	end
	ref_table[ref_key] = new_values
	return new_values
end

--

local current_index = 1
local cleanup_tables = nil
local get_table_for_cleanup = function()
	if not cleanup_tables then
		cleanup_tables = {
			{ G, "MOVEABLES" },
			{ G, "ANIMATIONS" },
			{ G.I, "NODE" },
			{ G.I, "MOVEABLE" },
			{ G.I, "SPRITE" },
			{ G.I, "UIBOX" },
			{ G.I, "POPUP" },
			{ G.I, "CARD" },
			{ G.I, "CARDAREA" },
			{ G.I, "ALERT" },
		}
	end
	current_index = (current_index % #cleanup_tables) + 1
	return cleanup_tables[current_index]
end

--

local function do_cleanup()
	cleanup_dead_elements(unpack(get_table_for_cleanup()))
end

local game_update_ref = Game.update
function Game:update(...)
	game_update_ref(self, ...)
	if Barium.cc.cleanup_dead_elements then
		do_cleanup()
	end
end
