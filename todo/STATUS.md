# Todo Status

## P0 — Do first, safe, immediately measurable
- [x] [P0-001](P0-001-self-disabling-onupdate.md) Self-disabling OnUpdate (Smoothie, FPS tracker, FrameGlow) — commit `41cd999`
- [x] [P0-002](P0-002-set-formatted-text.md) Reduce `format()+SetText()` allocs in tag hot paths — commit `ccb48e9`

## P1 — High impact, slightly more involved
- [x] [P1-001](P1-001-single-aura-scan.md) Single shared aura scan feeding all consumers — commits `9b57959`, `6361748`
- [x] [P1-002](P1-002-unit-health-percent-api.md) Use `UnitHealthPercent()` instead of 2-call + Lua division — already done (`perhp` in oUF, Tooltip.lua)
- [x] [P1-003](P1-003-totem-onupdate-throttle.md) Fix totem OnUpdate throttle 0.01s → 0.1s
- [ ] [P1-004](P1-004-nameplate-flatten-render-layers.md) `SetFlattensRenderLayers(true)` on nameplate frame pools
- [ ] [P1-005](P1-005-unregister-power-events-large-raids.md) Unregister power events in 25+ raids when power bars hidden

## P2 — Medium impact, focused changes
- [ ] [P2-001](P2-001-actionbar-slot-change-debounce.md) Debounce `ACTIONBAR_SLOT_CHANGED` during bar page swaps
- [ ] [P2-002](P2-002-set-cooldown-from-duration-object.md) `SetCooldownFromDurationObject` for aura cooldown sweeps
- [ ] [P2-003](P2-003-o1-unit-event-dispatch.md) O(1) unit event dispatch via `unitFrameMap` hash table
- [ ] [P2-004](P2-004-adaptive-ticker-intervals.md) Adaptive ticker intervals by raid size and combat state

## P3 — Architectural / future-facing
- [ ] [P3-001](P3-001-event-driven-range-checking.md) Event-driven range checking via `C_ActionBar.EnableActionRangeCheck`
- [ ] [P3-002](P3-002-set-alpha-from-boolean.md) `SetAlphaFromBoolean` for secret boolean scenarios
- [ ] [P3-003](P3-003-weak-keyed-frame-state.md) Weak-keyed frame state tables (taint safety)
- [ ] [P3-004](P3-004-aceevent-direct-dispatch.md) Replace AceEvent dispatch with direct frame handlers for hot events
