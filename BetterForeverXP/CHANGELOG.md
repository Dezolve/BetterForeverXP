# Better Forever XP 2.9.0

By Dezolve Labs

- Add independent Bar opacity and Text opacity sliders (10–100%, 5% steps) under Bar Appearance.
- Separate artwork and inline text into sibling render layers, preserving root interaction and global UI alpha inheritance.
- Apply settings immediately, persist validated preferences, and restore both to 100% with Reset all defaults. Reset position & size leaves opacity unchanged.
- Support XP and watched Reputation, all existing text modes, and unchanged detailed tooltips and resize affordances.

- Preserve an explicit request to switch to Reputation when no faction is watched yet; the next valid watched faction selects Reputation without compromising the saved XP restoration guard.

# Better Forever XP 2.8.1

By Dezolve Labs

- Add five independent inline visibility preferences under **Visible Information**: level/faction, current/total progress, percentage, remaining XP/reputation, and bar counts. All enabled by default.
- Adapt text regions to enabled fields, with width-aware fallback candidates that never reintroduce disabled information. Preserve the existing layout when all five are enabled.
- Center sparse selections (one or two fields) together across the bar, and center other customized text within its allocated regions. Add **Check all / Uncheck all** for the five fields only.
- Keep all 20 segments, detailed hover tooltips, number-format choices and three existing text modes. Settings apply immediately, persist, and reset to enabled.

# Better Forever XP 2.8.0

By Dezolve Labs

## Instance XP tracking

- Add a per-character tracker for current dungeon/raid XP **excluding quest turn-in rewards**, XP per hour, time spent inside and total equivalent bars earned across level-ups.
- Use the actual `QUEST_TURNED_IN` experience reward and reconcile it with XP snapshots regardless of event order. Preserve quest-exclusion totals through reloads, and show the excluded amount in the existing tooltip.
- Show Instance Session or Last Instance as a contextual section in the **existing** XP and Reputation hover tooltip; no new window or bar.
- Retain the most recent completed run until a new instance begins. Brief exits of at most 120 seconds into the same instance resume the prior run, without attributing XP or time spent outside.
- Restore active-run totals after reload/relog and rebaseline XP to avoid crediting progress earned while offline or outside.
- Introduce an enabled-by-default **Track dungeon XP** setting in Display & Interaction.
- Add a standalone pure-Lua regression suite for instance transitions, level-up XP, persisted state, runtime and run boundaries; retain existing bar/rep colors and controls.

# Better Forever XP 2.7.1

By Dezolve Labs

## User-choice persistence and bar count fixes

- Preserve a character's saved XP choice when watched Reputation data first arrives late during login or `/reload`; do not confuse a restored faction with a user reselecting it. Later genuine watched-faction changes still select Reputation.
- Display earned and remaining 5% divisions on the visible XP and Reputation bars with compact text (for example, `9.5 bars • 10.5 left`); retain the explicit `9.5/20 bars (10.5 left)` in both hover tooltips. Both halves sum to 20 after rounding.
- Make the default **Compact** numeric style truly abbreviated even on wide bars (for example, `26.7K / 111.8K`); **With commas** and **Exact** remain separate choices.
- Include standalone Lua behavioral regressions for relog state, watched changes and bar-count math. Optimize CI so internal pull requests do not duplicate branch packaging runs.
- No color, geometry or other bar design changes.

# Better Forever XP 2.7.0

By Dezolve Labs

## XP ↔ watched Reputation

- Adds left-click switching between Experience and the currently watched faction, with per-character mode persistence.
- Automatically displays Reputation when **Show as Experience Bar** is selected for a faction in WoW's Reputation panel; watches faction identity, not reputation gains, so manual switching back to XP remains respected.
- Uses Blizzard's `FACTION_BAR_COLORS` for standing hues with a restrained tube gradient and the same 20 metallic segments, silver midpoint marker and rounded endcaps.
- Adds standing, progress, remaining reputation and faction name to a dedicated reputation tooltip. Falls back to watched Reputation at level cap when XP is unavailable.
- Keeps right-click settings, drag/Shift-drag movement and external resize handles without unintended mode changes.
- Rebuilds the addon settings as a scrollable premium canvas with three distinct sections, translucent cards, clearly active text/format choices and a Dezolve Labs copyright/version footer.
- Preserves previous XP calculations, rested colors, quest-gold preview, text display preferences, SavedVariables, and existing controls. No Gold or Honor modes.

# Better Forever XP 2.6.2

By Dezolve Labs

## Text on hover as the default

- Makes **Text on hover** the default for new addon installations and Reset all settings.
- Preserves existing players' saved text-mode preferences, including Tooltip only and Always visible.
- Retains migration of legacy display preferences; no changes to quest XP, rested XP, bar rendering, or tooltips.

# Better Forever XP 2.6.1

By Dezolve Labs

## Rich quest-gold refinement

- Changes the completed quest XP preview from muted bronze to a richer, warmer golden-yellow gradient, with a subtle matched endcap sheen.
- Improves visual distinction from earned blue or purple XP, preserving the classic tube styling.
- No changes to quest calculations, rested coverage, settings persistence, markers, sizing, or tooltip math.

# Better Forever XP 2.6.0

By Dezolve Labs

## Completed quest XP preview

- Adds an optional gold/brass overlay showing XP from completed quests ready to turn in, directly after the earned XP portion of the bar.
- Updates the preview as quests are completed and turned in; earned XP, rested coverage, and previous tooltip math remain unchanged.
- Adds the **Preview completed quest XP** settings toggle, enabled by default, persisted with existing preferences and restored by Reset all defaults.
- Caps the visible preview at 100% of the current level while retaining precise next-level overflow in the tooltip.
- Preserves curved endcaps, 20 five-percent segments, steel dividers, the 50% marker, bar resizing, and three text visibility modes.
- Tunes the preview from bright gold to subdued warm brass after in-game testing.

# Better Forever XP 2.5.0

By Dezolve Labs

## In-game settings and proportional scaling

- Adds a built-in Settings → AddOns panel, accessible through `/bfxp`, `/bfxp options`, or right-clicking the XP bar (including while locked or over a resize zone).
- New installations start unlocked; existing installations retain their previous lock setting.
- Matches Blizzard's rested-state colors: earned XP stays electric blue while rested XP remains, then turns purple when the rested bonus reaches zero. The thin top highlight changes with it, and updates on `UPDATE_EXHAUSTION` without a reload.
- **Tube appearance pass:** replaces flat XP and background fills with vertical shading (light upper arc, dark lower edge) for blue rested, purple unrested, navy rested coverage and the empty track. Bevel highlights follow filled XP widths, and unsupported older clients gracefully retain solid colors.
- **Premium grooved segment markers:** preserves all 20 classic 5%-XP sections with 19 subtle two-layer dividers. A vertically shaded recessed core and faint glint give the lines a cylindrical/metallic feel matching the tube gradient. Both layers remain a fixed rendered-pixel width and share one snapped anchor, with earned/rested/empty contrast palettes and flat-color fallbacks. The 50% line stays slightly stronger under the native Blizzard arrow. XP values and the bar's shading are unchanged.
- **High-contrast groove and frame polish:** darkens the divider cores toward black and brightens their fading white edge so every 5% tick remains legible over blue/purple, navy and near-black. Slightly strengthens the 50% divider. Adds mouse-transparent dark inner top/bottom tube lines, a narrow white upper reflection and lower shadow drawn above the fills but below the markers and text; retains the existing tube gradient and corner trims.
- **Final thin-bar divider refinement:** makes the 5% groove 2 physical pixels instead of 3 when the configured bar height is 24px or less, and gently lightens/reduces the gunmetal opacity. Taller bars retain the existing 3px groove and color. Every marker keeps a full-height 1px neutral silver reflection, unchanged 5% positions, and the silver 50% chip anchored to its center. The styling cache keys include compact/tall mode so resizing updates instantly without requiring XP movement.
- **Full-height brushed-steel dividers:** keeps all 20 XP sections and the exact center alignment, but gives all 19 dark gunmetal grooves one continuous full-height silver reflection. Uses the same neutral steel RGB values everywhere, with minor opacity adjustments for legibility over earned, rested, and empty XP. Resets tick texture base tints before applying gradients (with flat-color fallback) and softly cool-tints the original Blizzard 50% marker to match. Rested blue/purple, rounded ends, tooltip modes, and resizing are unaffected.
- **Final frame and centered-groove alignment:** removes the redundant dark upper tube stripe, fixes curved cap-to-rail joins and extends blue/purple/rested top sheen and bottom shade right into the rounded ends. Rebuilds all 19 5%-XP dividers as 3-physical-pixel dark grooves with a silver and bright white 1px reflection **inside the same centerline** instead of offset beside it. The native silver 50% exhaustion marker anchors to that centered glint without arbitrary nudges. All 20 segments, hover-text modes, tooltips, colors and resize controls remain intact.
- **Restored three-way XP text display:** Settings now offers **Tooltip only**, **Text on hover** and **Always visible** as one exclusive selection instead of dropping hover labels. The clean tooltip-only bar stays the default for new installs, while previous persistent and hover-only display preferences are migrated. Switching modes updates immediately and keeps the detailed tooltip and all 20 bar segments intact.
- **Tooltip-only bar and precise percentages:** keeps the XP tube clean both at rest and while hovered, showing all data in the tooltip. Adds an opt-in **Always show XP text on bar** checkbox with saved preference migration (prior permanent-text choices remain permanent). Displays 2 decimal places for progress below 1%, 1 decimal place otherwise, and **<0.01%** for very small nonzero completion in both tooltip and optional bar text. All 20 markers, native silver 50% arrow, XP values and resizing remain unchanged.
- **Responsive XP text fix:** prevents the center and right strings from drawing into each other at taller font sizes by giving all three columns non-overlapping widths. Every label tests its actual unbounded rendered width and progressively shortens the content (without losing exact XP information in the tooltip). Adds faint per-word-size dark scrims above the dividers and below large white text, avoiding full-width panels. Keeps thin XP bars scrim-free, the 20 segments visible and the silver midpoint marker intact.
- **Cobalt + readability refinement:** corrects a double-tinted 1px gradient on the rounded cap strips, removing the mismatched blue band at the left edge. Uses one shared deep Blizzard-style cobalt palette and samples trimmed endcap gradients at the same vertical positions as the main bar. The 20 segment boundaries and earned/rested fill boundaries now use precise absolute percentages of the full rounded tube width, while retaining physical-pixel snapping. XP labels gain a heavier black outline at larger text sizes without obscuring any 5% marker.
- **Shared tube geometry fix:** removes square background corners instead of hiding them under black textures. Paints the gradient background and blue/purple/rested fill through genuinely rounded, height-adjusting end strips. The main StatusBars, progress/spark positions and 19 scale-snapped 5% dividers share the same inner visual width. Replaces stacked black notch blocks with continuous black/silver groove strokes and centered white reflections. A single rounded metallic border and native Blizzard 50% arrow remain intact; dragging, tooltips and resize handles are unchanged.
- **Unified rounded-border alignment:** removes the redundant full-width rectangular border and derives the straight steel rails and side edges from the same radius profile as the curved tube caps. Insets the dark/white inner highlights so they cannot protrude through the caps, with consistent steel colors and mouse-transparent decorative layers. Keeps the taller tube, 20 beveled XP divisions, 50% arrow and all controls intact.
- **Structural tube rebuild:** replaces barely-visible 2px corner cuts with height-aware stepped circular endcaps (up to 16px radius) and matching metal contours. The dark top/bottom rims and lower shading now adapt to bar height instead of disappearing on large bars. Each of the 19 groove dividers also gets a strong white center reflection between solid dark top/bottom sockets, scaling correctly from 10px to 120px high. Original Blizzard 50% art, all 20 segments, rested color switching, tooltip and drag controls remain unchanged. The contours are decorative rather than game-window clipping masks.
- Adds invisible hover-resize zones: **a compact target below the center** adjusts height, **right edge** adjusts width, and **bottom-right corner** adjusts both. The height target is 96×18px with a clear gap from the bar and no expanded mouse hit rect, preserving click-drag and tooltips even at 10px height.
- Uses the **original Blizzard UI silver exhaustion-tick texture** for the permanent 50% marker: one filled, symmetric 32px image instead of multiple rotated rectangles. The artwork is centered over the halfway tick, remains mouse-transparent, and can be switched off instantly through **Show 50% marker** (enabled by default; persisted and resettable).
- Refines hover affordances: hovering just below the midpoint reveals a compact gold line; the right edge shows a vertical grip; the bottom-right gold L-grip sits outside the bar and adapts to its height. All resize hints hide off hover or when locked.
- Improves visibility of the bottom-right resize corner on the unearned/empty portion of the bar: a softer translucent navy plate sits behind brighter gold L-shaped strokes and highlights with explicitly higher draw layers. No changes to mouse hit targets or earned XP colors.
- Keeps the height grabber as a standalone warm-gold line with a thin translucent shadow instead of a bulky black plate.
- Keeps direct mouse tracking and fixed opposite edges, and increases the proportional bar/text scale slider maximum from 2× to 3× (default remains 1×).
- Locking the bar disables edge resizing and disables ordinary dragging; Shift-drag remains available.
- Adds panel controls for enabled state, bar lock, Blizzard bar visibility, width, height, scale, number format, and resets.
- Fixes the **Hide Blizzard's XP bar** checkbox so unchecking actually restores frames previously hidden by Better Forever XP without a reload. Only addon-hidden frames are restored, and changes made in combat apply afterward.
- Expands configurable bar height up to 120 pixels (three times the previous 40px limit), with taller bars gradually enlarging their text. The default height remains 16px.
- Adapts text layout across narrow, medium, and wide bar widths so labels do not overlap.
- Connects the number format option to the main bar's visible XP values.
- Adds **XP into next level** immediately below **After turn-ins** in the XP hover tooltip. Shows ready-quest XP carried beyond the current level threshold (0 XP if no overflow), along with the following level's percentage using a verified in-game XP curve or an explicitly approximate Classic XP lookup. Never divides by the current XP cap or invents percentages for unknown XP curves.
- Preserves previous XP calculations, tooltip details, session tracking, and slash commands.

# Better Forever XP 2.4.1

By Dezolve Labs

Initial public release for WoW Forever beta.

## Highlights

- Slim, standalone modern XP bar with a configurable position, width, height, and scale.
- Wider 1,100-pixel default better matches Blizzard's full-width presentation.
- Twenty visible 5% divisions with bars-left estimates rounded to the nearest half-bar.
- All 5% dividers now use a consistent visual weight.
- Distinct earned, rested, and unearned XP colors.
- Blizzard-inspired hierarchy uses electric-blue earned XP, dark-navy rested coverage, near-black empty space, and warm metallic boundary markers.
- Explicit status-bar layering keeps earned XP visibly above rested coverage.
- Outlined bar labels remain readable across bright, rested, and empty segments.
- Remaining XP label now explicitly reads “XP left” for faster scanning.
- Subtle Dezolve Labs branding integrated into the tooltip title.
- Exact comma-formatted values alongside compact values such as `4,500 (4.5K)`.
- Sectioned hover details for progress, rested XP, completed quest turn-ins, leveling pace, XP/hour, and ETA.
- Session XP and rate survive `/reload` while fresh logins begin a new session.
- Blizzard's default tracking bar can be hidden or restored.
