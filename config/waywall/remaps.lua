local helpers = require("waywall.helpers")

return {
	remapped_kb = {
		["CapsLock"] = "F3",
		["mmb"] = "RIGHTSHIFT",
		["mb4"] = "0",
		["a"] = "o",
		["d"] = "r",
		["q"] = "a",
		["b"] = "d",
		["o"] = "q",
		["r"] = "b",
		["grave"] = "backspace", -- replace to zero when mb5 is cahnged to pick block
	},

	normal_kb = {
		-- Keys to remain active during chat/menu mode (if any)
	},
}
