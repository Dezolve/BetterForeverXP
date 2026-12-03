-- Runs under plain Lua 5.4 in CI, no WoW client dependencies.
local addon = {}
assert(loadfile("BetterForeverXP/ProgressLogic.lua"))("BetterForeverXP", addon)

local cases = 0
local function Equal(actual, expected, name)
    cases = cases + 1
    assert(actual == expected, name .. ": expected " .. tostring(expected) .. ", got " .. tostring(actual))
end

-- Twenty visible segments. Half-bars are deliberately rounded once so
-- progress and the "left" value always total exactly twenty.
Equal(addon.BarsProgressText(0), "0/20 bars (20 left)", "zero")
Equal(addon.BarsProgressText(0.25), "5/20 bars (15 left)", "quarter")
Equal(addon.BarsProgressText(0.75), "15/20 bars (5 left)", "three-quarters")
Equal(addon.BarsProgressText(0.775), "15.5/20 bars (4.5 left)", "partial")
Equal(addon.BarsProgressText(1), "20/20 bars (0 left)", "complete")
Equal(addon.BarsProgressText(-1), "0/20 bars (20 left)", "negative clamped")
Equal(addon.BarsProgressText(2), "20/20 bars (0 left)", "overfull clamped")

-- The visible bar omits the already obvious /20 while still showing both
-- earned and remaining divisions. Tooltip text above stays explicit.
Equal(addon.CompactBarsProgressText(0), "0 bars • 20 left", "compact zero")
Equal(addon.CompactBarsProgressText(0.25), "5 bars • 15 left", "compact quarter")
Equal(addon.CompactBarsProgressText(0.467), "9.5 bars • 10.5 left", "compact screenshot fraction")
Equal(addon.CompactBarsProgressText(0.75), "15 bars • 5 left", "compact three-quarters")
Equal(addon.CompactBarsProgressText(0.775), "15.5 bars • 4.5 left", "compact partial")
Equal(addon.CompactBarsProgressText(1), "20 bars • 0 left", "compact complete")

-- Character manually clicked back from Rep to XP, then reloaded. During
-- initialization the watched faction is missing and arrives via UPDATE_FACTION.
-- That first non-nil watcher must be baseline only; never force Rep.
local relog = addon.NewWatchedSelection(true)
relog:Prime(nil)
Equal(relog:Observe(nil), false, "reload missing faction")
Equal(relog:Observe(72), false, "late faction restoration respects saved XP")
Equal(relog:Observe(72), false, "rep gain with same watched ID")
Equal(relog:Observe(73), true, "select different watched faction")
Equal(relog:Observe(73), false, "additional rep gain")
Equal(relog:Observe(nil), false, "unwatch")
Equal(relog:Observe(73), true, "recheck same faction requests Rep")

-- If the API has already returned faction data on ADDON_LOADED or
-- PLAYER_ENTERING_WORLD, that data is also a baseline rather than a click.
local immediate = addon.NewWatchedSelection(true)
immediate:Prime(72)
Equal(immediate:Observe(72), false, "present on login")
Equal(immediate:Observe(74), true, "later explicit selection")

-- Re-entering a zone with a temporarily nil faction cannot wipe an existing
-- baseline via Prime(nil). Explicit UPDATE_FACTION(nil) still supports unwatch.
local zone = addon.NewWatchedSelection(true)
zone:Prime(72)
zone:Prime(nil)
Equal(zone:Observe(72), false, "zone entry nil does not steal focus")

-- A fresh character has no saved mode to override, so choosing a watched
-- faction can still switch to Reputation automatically.
local fresh = addon.NewWatchedSelection(false)
fresh:Prime(nil)
Equal(fresh:Observe(72), true, "new install selects tracked Reputation")
Equal(fresh:Observe(72), false, "new install duplicate unchanged")

-- Existing character with saved XP and no watched faction clicks the bar,
-- sees the prompt, then selects a faction. First valid data is explicit intent.
local requested = addon.NewWatchedSelection(true)
requested:Prime(nil)
requested:RequestReputation()
Equal(requested:Observe(nil), false, "pending click survives nil update")
Equal(requested:Observe(nil), false, "pending click survives repeated nil")
Equal(requested:Observe(72), true, "first watched faction fulfills explicit request")
Equal(requested:Observe(72), false, "request consumed only once")
requested:Prime(72)
Equal(requested:Observe(72), false, "manual XP return stays selected")
Equal(requested:Observe(73), true, "later faction switch remains supported")

-- World-entry priming must not swallow an explicit request.
local primedRequest = addon.NewWatchedSelection(true)
primedRequest:RequestReputation()
primedRequest:Prime(72)
Equal(primedRequest:Observe(72), true, "priming does not consume request")
Equal(primedRequest:Observe(72), false, "primed request consumed")

-- Cancelling on reset/disable prevents stale requests changing later mode.
local cancelled = addon.NewWatchedSelection(true)
cancelled:RequestReputation()
cancelled:CancelRequest()
Equal(cancelled:Observe(72), false, "cancelled request retains saved XP guard")
Equal(cancelled:Observe(73), true, "later genuine faction change still works")

-- No pending request survives a new tracker/session.
local priorSession = addon.NewWatchedSelection(true)
priorSession:RequestReputation()
local newSession = addon.NewWatchedSelection(true)
Equal(newSession:Observe(72), false, "relog does not retain pending click")

-- A first valid selection following manual mode selection should not be
-- mistaken for a faction change just because the earlier event was delayed.
local manual = addon.NewWatchedSelection(false)
manual:Prime(72)
manual:CancelRequest()
Equal(manual:Observe(72), false, "manual selection baselines current watcher")
Equal(manual:Observe(nil), false, "manual selection can be cleared")
Equal(manual:Observe(72), true, "recheck after manual selection")

-- Exhaust all five toggle combinations at each layout breakpoint.
local names = {"identity", "progress", "percent", "remaining", "counts"}
local fields = {}
for i, name in ipairs(names) do fields[name] = {"<" .. name .. ">", "<" .. name .. ">", i} end
for mask = 0, 31 do
    local settings = {}
    for i, key in ipairs(addon.InlineFieldSettings) do
        settings[key] = math.floor(mask / 2^(i - 1)) % 2 == 1
        Equal(addon.IsInlineFieldSetting(key), true, "known inline setting")
    end
    Equal(addon.AllInlineFieldsEnabled(settings), mask == 31, "default layout detection")
    for _, width in ipairs({300, 529, 530, 829, 830, 1600}) do
        local groups = addon.BuildInlineGroups(settings, width, fields)
        local all = {}
        for _, group in ipairs(groups) do
            assert(#group > 0, "empty group must collapse")
            local candidates = addon.InlineLabelCandidates(group)
            all[#all + 1] = candidates[1]
            for _, candidate in ipairs(candidates) do
                for i, name in ipairs(names) do
                    if not settings[addon.InlineFieldSettings[i]] then
                        Equal(candidate:find("<" .. name .. ">", 1, true), nil, "disabled field never leaks")
                    end
                end
                assert(not candidate:match("^%s*•") and not candidate:match("•%s*$"), "orphan separator")
            end
        end
        local full = table.concat(all, " ")
        for i, name in ipairs(names) do
            Equal(full:find("<" .. name .. ">", 1, true) ~= nil,
                settings[addon.InlineFieldSettings[i]], "enabled fields appear in full candidates")
        end
        local enabled = 0
        for _, key in ipairs(addon.InlineFieldSettings) do
            if settings[key] then enabled = enabled + 1 end
        end
        if enabled == 0 then
            Equal(#groups, 0, "all off is clean")
        elseif enabled <= 2 then
            Equal(#groups, 1, "minimal fields share one centered region")
            Equal(#groups[1], enabled, "centered region keeps every enabled field")
        end
    end
end
Equal(addon.IsInlineFieldSetting("textMode"), false, "text mode separate")
local fallback = addon.InlineLabelCandidates({{"LONG", "S", 1}, {"95%", "95%", 5}})
Equal(fallback[1], "LONG  •  95%", "full candidate")
Equal(fallback[2], "S  •  95%", "short candidate")
Equal(fallback[3], "95%", "priority fallback")

local bulk = {textMode = "hover", numberFormat = "exact", width = 1100, enabled = true}
Equal(addon.ApplyInlineFieldSelection(bulk, false), true, "uncheck all")
for _, key in ipairs(addon.InlineFieldSettings) do Equal(bulk[key], false, "bulk off") end
Equal(addon.ApplyInlineFieldSelection(bulk, "invalid"), false, "reject invalid bulk value")
for _, key in ipairs(addon.InlineFieldSettings) do Equal(bulk[key], false, "invalid leaves fields alone") end
Equal(addon.ApplyInlineFieldSelection(bulk, true), true, "check all")
for _, key in ipairs(addon.InlineFieldSettings) do Equal(bulk[key], true, "bulk on") end
Equal(bulk.textMode, "hover", "keep text mode")
Equal(bulk.numberFormat, "exact", "keep number format")
Equal(bulk.width, 1100, "keep size")
Equal(bulk.enabled, true, "keep bar enabled")

print("ProgressLogic regression PASS: " .. cases .. " behavioral assertions")
