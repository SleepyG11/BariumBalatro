local nuGC_ref = nuGC
function nuGC(time_budget, memory_ceiling, disable_otherwise)
	if not Barium.cc.gc.enabled then
		return nuGC_ref(time_budget, memory_ceiling, disable_otherwise)
	end
	if G.STATE == G.STATES.HAND_PLAYED then
		time_budget = math.max(time_budget or 0, 0.01667)
	end
	return nuGC_ref(
		time_budget or Barium.cc.gc.time_budget,
		memory_ceiling or Barium.cc.gc.memory_ceiling,
		disable_otherwise
	)
end
