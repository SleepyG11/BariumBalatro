local nuGC_ref = nuGC
function nuGC(time_budget, memory_ceiling, disable_otherwise)
	if not Barium.cc.gc.enabled then
		return nuGC_ref(time_budget, memory_ceiling, disable_otherwise)
	end
	return nuGC_ref(
		time_budget or Barium.cc.gc.time_budget,
		memory_ceiling or Barium.cc.gc.memory_ceiling,
		disable_otherwise
	)
end
