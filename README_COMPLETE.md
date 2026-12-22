# EZEE PORTAL — Complete Roadmap Package (2026-12-12)

This package makes the roadmap **fully actionable**. Every new Priority item has a real part-file checkpoint with tasks, acceptance criteria, tests and progress-log hooks.

## Files to place in `C:\EZEE PORTAL`

| Package path | Destination |
|---|---|
| `docs/development/MASTER_ROADMAP.md` | `docs\development\MASTER_ROADMAP.md` **(replace)** |
| `docs/development/parts/PART_15_REMOTE_MOBILE.md` | `docs\development\parts\PART_15_REMOTE_MOBILE.md` **(replace)** |
| `docs/development/parts/PART_24_SANDBOX_VALIDATION.md` | `docs\development\parts\PART_24_SANDBOX_VALIDATION.md` **(replace)** |
| `docs/development/parts/PART_26_INTEGRATION_RELEASE.md` | `docs\development\parts\PART_26_INTEGRATION_RELEASE.md` **(replace)** |
| `docs/development/parts/PART_23_EVOLVE_LEARNING.md` | `docs\development\parts\PART_23_EVOLVE_LEARNING.md` **(replace)** |
| `tools/roadmap_status.bat` | `tools\roadmap_status.bat` **(new)** |

> The part files keep all previously closed `[x]` tasks and only **add** the new checkpoints. Existing progress is not lost.

## New checkpoints (exactly what the continuing AI must implement)

### Priority 1 — Infrastructure bridge (do first)

| ID | File | What |
|---|---|---|
| **P15d.1–P15d.4** | PART_15 | Trusted Device (register, scoped capabilities, revoke, UI, tests) |
| **P24g.1–P24g.4** | PART_24 | Evolve ↔ Sandbox probe wiring (`set_sandbox_probe` at startup) |

### Priority 2 — UI for testability (after Priority 1)

| ID | File | What |
|---|---|---|
| **P26b-UI.1** | PART_26 | Core as default landing page |
| **P26b-UI.2** | PART_26 | Secondary surfaces moved into menus/sub-menus |
| **P26b-UI.3** | PART_26 | Grok-style floating chat circle / orb |
| **P26b-UI.4** | PART_26 | Tests + acceptance for the UI letter |
| (existing) P26b.1–P26b.4 | PART_26 | Full nav consolidation, Intelligence Center, Timeline, quality pass |

### Priority 3 — Extra features (after Priority 2)

| ID | File | What |
|---|---|---|
| **P23i.1–P23i.5** | PART_23 | OmniRoute-style combo / fallback chains, free-tier awareness, richer explainability |

### Priority 4 — Core & Voice depth
Continues inside existing Core / Voice modules after the UI is testable. No new letter required in this package; follow PART_19 / PART_20 and user images when they arrive.

## Status check on Windows

```bat
cd /d "C:\EZEE PORTAL"
tools\roadmap_status.bat
```

(The `.bat` tries `py -3`, then `python`, then `python3` so the Microsoft Store alias error is avoided.)

## Order of work for the continuing AI

1. Read `MASTER_ROADMAP.md` completely.
2. Run `tools\roadmap_status.bat`.
3. Implement **P24g** (Evolve↔Sandbox) and **P15d** (Trusted Device) — one overlay each.
4. After user acceptance → implement **P26b-UI** (Core landing + floating circle). Wait for user images before final visual assets.
5. After UI is accepted → **P23i** (OmniRoute-style routing) and other extra features one checkpoint at a time.
6. Core / Voice depth in parallel only when the user explicitly allows.

The AI must not claim “information is missing”. Everything required is in the part files above.
