-- D-day countdown for the right status bar.
local M = {}

M.target = { year = 2027, month = 1, day = 24 }
M.icon = "🎯 "

-- Whole days from local today to the target date (negative once it has passed).
function M.days_left()
	local now = os.date("*t")
	-- Noon on both dates keeps DST shifts from skewing the day count.
	local today = os.time({ year = now.year, month = now.month, day = now.day, hour = 12 })
	local target = os.time({ year = M.target.year, month = M.target.month, day = M.target.day, hour = 12 })
	return math.floor(os.difftime(target, today) / 86400 + 0.5)
end

-- Status cell text: "D-58", "D-Day", or "D+3" after the date.
function M.cell()
	local d = M.days_left()
	if d > 0 then
		return M.icon .. "D-" .. d
	elseif d == 0 then
		return M.icon .. "D-Day!"
	end
	return M.icon .. "D+" .. -d
end

return M
