Barium = setmetatable({
	version = "0.1.0",
}, {})

require("barium/utils")
require("barium/config")
require("barium/ui")

require("barium/optimizations/gc")
require("barium/optimizations/dead_elements")
require("barium/optimizations/optimize_ui")
