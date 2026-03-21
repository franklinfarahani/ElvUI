# Todo Status

## P0 — Do first, safe, immediately measurable
- [x] [P0-001](P0-001-self-disabling-onupdate.md) Self-disabling OnUpdate (Smoothie, FPS tracker, FrameGlow) — commit `41cd999`
- [x] [P0-002](P0-002-set-formatted-text.md) Reduce `format()+SetText()` allocs in tag hot paths — commit `ccb48e9`

## P1 — High impact, slightly more involved
- [x] [P1-001](P1-001-single-aura-scan.md) Single shared aura scan feeding all consumers — commits `9b57959`, `6361748`
- [x] [P1-002](P1-002-unit-health-percent-api.md) Use `UnitHealthPercent()` instead of 2-call + Lua division — already done (`perhp` in oUF, Tooltip.lua)
- [x] [P1-003](P1-003-totem-onupdate-throttle.md) Fix totem OnUpdate throttle 0.01s → 0.1s
- [x] [P1-004](P1-004-nameplate-flatten-render-layers.md) `SetFlattensRenderLayers(true)` on nameplate frame pools — commit `350543536a`
- [x] [P1-005](P1-005-unregister-power-events-large-raids.md) Unregister power events in 25+ raids when power bars hidden — commit `82c5233`

## P2 — Medium impact, focused changes
- [x] [P2-001](P2-001-actionbar-slot-change-debounce.md) Debounce `ACTIONBAR_SLOT_CHANGED` during bar page swaps — already implemented in LibActionButton-1.0.lua (lines 147-166, 1603-1611)
- [x] [P2-002](P2-002-set-cooldown-from-duration-object.md) `SetCooldownFromDurationObject` for aura cooldown sweeps — already implemented in Auras.lua Retail path (lines 386-405)
- [x] [P2-003](P2-003-o1-unit-event-dispatch.md) O(1) unit event dispatch via `unitFrameMap` hash table — already done; oUF uses `RegisterUnitEvent` (WoW dispatches only to matching frames), ElvUI has `UF.units[unit]` map
- [x] [P2-004](P2-004-adaptive-ticker-intervals.md) Adaptive ticker intervals by raid size and combat state — commit `8d68ad7`

## P3 — Architectural / future-facing
- [x] [P3-001](P3-001-event-driven-range-checking.md) Event-driven range checking via `C_ActionBar.EnableActionRangeCheck` — already done (LibActionButton:1511,1622 + oUF range:118-119)
- [x] [P3-002](P3-002-set-alpha-from-boolean.md) `SetAlphaFromBoolean` for secret boolean scenarios — already done (oUF range:62, castbar:418, auras:261, oUF_Fader:58)
- [x] [P3-003](P3-003-weak-keyed-frame-state.md) Weak-keyed frame state tables (taint safety) — commits `bde862d`, `bb0ef25`; all ActionBars Blizzard-frame properties (commandName, parentName, db, handleBackdrop, IsSkinned) migrated; Skins.lua IsSkinned deferred (non-secure frames, lower risk)
- [ ] [P3-004](P3-004-aceevent-direct-dispatch.md) Replace AceEvent dispatch with direct frame handlers for hot events
