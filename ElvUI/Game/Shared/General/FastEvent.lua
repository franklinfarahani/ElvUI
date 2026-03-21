local ElvUI = select(2, ...)
local E = ElvUI[1]

local next, pcall = next, pcall
local CreateFrame = CreateFrame

-- FastEvent: direct O(1) dispatch for high-frequency events, bypassing AceEvent/CallbackHandler overhead.
-- Usage:
--   E.FastEvent.Register(module, event, fn)   -- fn(event, ...)
--   E.FastEvent.Unregister(module, event)

local FastEvent = {}
E.FastEvent = FastEvent

local handlers = {}  -- [event][module] = fn
local frame = CreateFrame('Frame')
frame:SetScript('OnEvent', function(_, event, ...)
	local h = handlers[event]
	if not h then return end
	for _, fn in next, h do
		pcall(fn, event, ...)
	end
end)

function FastEvent.Register(module, event, fn)
	if not handlers[event] then
		handlers[event] = {}
		frame:RegisterEvent(event)
	end
	handlers[event][module] = fn
end

function FastEvent.Unregister(module, event)
	local h = handlers[event]
	if not h then return end
	h[module] = nil
	if not next(h) then
		handlers[event] = nil
		frame:UnregisterEvent(event)
	end
end
