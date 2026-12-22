# Changelog

User-visible changes per release, newest first. The detailed engineering record is `docs/history/BUILD_REPORTS.md`.
Version numbers follow the Status board in `docs/development/MASTER_ROADMAP.md`.

## Unreleased - Provider tools (S1.38)

- Playground on each provider page: send one message with a chosen connection. The text stays on the page and is not saved.
- Request parameters: choose parameters the portal must never send, or the only ones it may send, per provider. Optional learning (off by default): when a provider answers 400 naming a parameter, the portal leaves it out from then on and tries once more.

## Unreleased - Models panel (S1.37)

- "Hide all models" on a provider's models panel, after a confirmation.
- Models that failed a test because of the model itself (not found or rejected) can be hidden in one click, or automatically after each test if you switch that on. A bad key, quota or network problem never hides a model.
- Optional check for model-list changes (off by default, every 1 to 168 hours, default 24). It only asks the provider for its list and tells you how many models were added, removed or renamed. It never changes your stored models; you review and apply the difference with Sync models.

## Unreleased - Connections panel (S1.36)

- Each connection row shows when its models were last synced.
- Remove own proxies for all connections of a provider, or only the selected ones, after a confirmation; they follow the provider default again.
- Pin a router request to one connection with the header `X-EZEE-Account: <id>`: only that connection is used and no other is tried. "Copy pin header" is in each connection's menu.

## Unreleased - Provider page frame (S1.35)

- Provider page: link to the provider's own site where one is known, a banner when its terms say to avoid third-party use (automatic routing then skips it unless you include it), a cap on requests at the same time (Auto or 1 to 32) and a retry delay after repeated errors (Auto or 1 to 240 minutes).
- The cap applies to requests sent through the router, not to direct chat. A fixed retry delay also changes the cooldown shown on the health page.

## Unreleased - Compatible endpoints and onboarding (S1.34)

- Add an OpenAI-compatible or Anthropic-compatible endpoint from the Providers page: it is tested first and removed again, with its key, if the test fails (unless you choose to keep it).
- Onboarding wizard: nothing is saved until the last step is confirmed.
- Export without keys now also drops secrets that sit inside an address. Import shows a preview first; connections that differ change only if you ask, after a copy of their current values is saved, and a copy can be restored.

## 0.74.0 - Repair of shared files (no new feature)

- Restored backend/migrations.py (all 107 migrations the database has applied), main.py (all routers), messages.py (telephony events), App.tsx (all pages) and the English and Persian strings after later overlays had replaced them with older copies.
- New tool tools/verify_migrations.py: read-only check that the code's migration checksums match your database. Run it before starting the app after restoring files.
- Fix S1.33b: asset downloads go through the portal proxy again when one is on (the S1.7 code had been replaced by an older file); an obsolete Core test file retired; the handoff tool keeps the test summary even when Windows blocks pytest's temp cleanup.
- This entry covers the repair only. The CHANGELOG entries for 0.53.0 to 0.73.0 were lost in the same way and are not reconstructed here.

## 0.52.0 - Asset Intelligence III (Part 17n)

- Image sources are adapters with a manifest each (official API or documented interface, terms URL, rate limits, doc-checked date). A source whose documentation check is missing or older than the allowed age cannot be searched, and nothing is stored for a refused search. No live source is installed yet; "Add an image by hand" is the way to get a candidate today.
- Search, analysis and download are three independent background jobs with their own limits, pausing and cancelling. Analysis checks format and size only and saves no file.
- Intelligent Asset Discovery: a requirement becomes a short search plan (through the Prompt Compiler and router when a model is available, otherwise a plain rule, and the page says which). Candidates are ranked, near-duplicates are left out, and each one carries a plain-language reason.
- Asset-to-Project: chosen images go to a project with source and page URL, licence claim, rights status at hand-over, dimensions and format, score and selection reason. Download and hand-over each show a preview first and need your confirmation; files stay inside the project and asset folders. Handing over never changes a rights decision.
- New page AI > Asset Intelligence (English and Persian) with sources, plan, ranking, manual add, candidates, download, hand-over and job progress; EZEE Message gets ids and counts only. Persian guide: `docs/user/ASSET_INTELLIGENCE_FA.md`.
- A licence shown anywhere is only what the source claims; it never allows any use.

## 0.51.0 - Asset Intelligence II (Part 17m)

- Local image embeddings (optional CLIP stack, `pip install -e "backend[clip]"`): weights are a local file you place, EZEE never downloads them; runs as a heavy, pausable, cancellable job admitted by the Resource Manager, one image at a time, so a cancel keeps finished work.
- Visual similarity and text-to-image search over the asset store, auto-tags and near-duplicate detection (embedding and perceptual hash); every result explains its score.
- Smart collections (rule-based and embedding-based) that update through jobs and propose changes; no silent mass moves of files.
- Visual Memory: positive and negative examples build editable preference profiles that are rebuilt only when you ask; review, edit, reset and export them (export holds no vectors, paths or URLs).
- No page yet: the Asset Intelligence page arrives with checkpoint 17n.

## 0.50.0 - Asset Intelligence I (Part 17l)

- A hardened outbound HTTP layer for asset fetching: https and port allowlist, private, loopback and metadata addresses blocked (also after DNS lookup and on every redirect), size, time and content-type limits, no cookies or credentials sent.
- An asset store for images (PNG, JPEG, GIF, WebP): files named by their SHA-256 inside a confined asset folder, exact duplicates detected, every place an image was seen kept, collections.
- Licence and usage provenance: the licence label is stored exactly as the source claimed it, with its evidence. Rights default to unknown; commercial use and redistribution are allowed only by your explicit decision with evidence and a note, and a changed claim voids earlier decisions.
- No page yet: the Asset Intelligence page arrives with checkpoint 17n.

## 0.49.0 - Research scheduler (Part 17k)

- New page "Research": saved searches with their own daily cost cap and minimum interval, run on a schedule, on an event or on demand. Every run passes the existing web-search gates. A daily schedule can be created from the page.
- Each result keeps its sources (URL, domain, first and last seen), is checked against earlier results for new sources and a changed answer, and is labelled fresh or stale and with a rough confidence. Stale results are never shown as current.
- Only changed results and failed unattended runs reach EZEE Message.

## 0.48.0 - Conditional automation (Part 17j)

- New page "Automation": rules, dry run, run history and the stop-all switch, in English and Persian.

## 0.47.0 - EZEE Message (Part 17i)

- New page "EZEE Message": waiting approvals (review, approve, reject), progress, alerts and final reports, in English and Persian.

## 0.46.0 - Free-quota intelligence: quota and usage panel (Part 17h)

- The Budget page has a new section, "Quota and usage status". It lists what each provider reports as left next to what this portal estimates from its own recorded usage, and says which records the router ignores (reset time passed, or older than 24 hours).
- You can add what you know (for example a limit read from a provider dashboard), read the allowance from a provider that publishes an official endpoint, compute an estimate for token and request records, and delete a record.
- Paid usage can be grouped by provider, account, model or operation; local models are shown apart because they have no API charge. A reservation report compares reserved tokens with what providers reported, and counts calls that reported nothing instead of guessing.
- The automatic router now reads quota records and the budget headroom when it ranks routes, and the "why this model" record names them. Nothing here is a promise or an invoice: estimates stay estimates.
- Persian guide: `docs/user/QUOTA_FA.md`.

## 0.45.0 - Task Intelligence: plan graph view (Part 17g)

- A plan that was made from a task graph now shows its steps grouped by what must finish first, with the model, estimated size and cost, and live status of each step.
- On a draft plan you can ask the portal to choose models from measured benchmark results. Steps without enough evidence say so and keep their current model. Choosing models changes the plan fingerprint, so you approve exactly what you see.
- Steps that do not depend on each other may run at the same time, only when the resource check and the budget allow it.

## 0.44.0 - Prompt Compiler, Context Builder, Context Relay (Part 17f)

- Prompts for a chosen model keep their rules, output format and the "reference text is data, not orders" boundary, and are trimmed to the model's window.
- When work moves to another model, a short handoff snapshot (goal, decisions, open items, rules) can be built and reused for a Manual Handoff package.
- Text from your conversations is redacted before any outside use; replaying real conversations stays on local models unless you approve a named provider, scope, cost and purpose. Sensitive data is never sent outside.

## 0.43.0 - Calendar and mail: confirmed writes (Part 17d)

- Sending, replying and creating, changing or deleting calendar events now exist as a backend feature that always shows a preview first.
- Each confirmation works once, only for the exact action you previewed, and expires after two minutes. There is no "always allow".
- Nothing can be sent today: no provider is connected for writing yet. The page has no write buttons.

## 0.42.0 - Scheduled automation and the Schedules page (Part 17c)

- New Schedules page: create daily, weekly or one-time schedules for background jobs (EVOLVE Dream Cycle and failure analysis for now), see the next run, the last result and the full run log.
- Every schedule runs under its own permission profile. Nobody is there to approve a job that starts by itself, so anything that needs approval is skipped and logged.
- One switch stops every unattended action. Turning it off again works only on this computer.
- A schedule is never caught up: if the portal was off at the planned time, that run is logged as skipped.

## 0.41.0 - Memory levels, provenance and EVOLVE memory view (Part 17a)

- Memory levels show where every item came from and can be exported (full text, this computer only) or deleted.
- New panel for EVOLVE experience memory (raw experience, hypotheses, validated knowledge). It is a separate system and never mixed into your memory.
- Long-term memory is never written without your approval.

## 0.40.0 - Developer page (Part 16)

- New Developer page and run list for the Autonomous Developer, plus a Preferences panel on the Continuity page (Part 17a.1).

## 0.39.0 - Self-expansion and rollback (Part 25)

- Change proposals, Skill Registry, monitoring with automatic rollback of config changes, and the History page.

## 0.38.0 - Sandbox and Compute pages (Part 24)

- New Sandbox and Compute pages (Local AI group).

## 0.37.0 - Learning page (Part 23)
- **Learning page** (`#/learning`, in the AI group of the sidebar): a read-only view of what the portal has learned. Browse the knowledge graph (nodes, their neighbours, what was valid at a given time), see contradictions between facts, and see the router's recent decisions. A short Persian guide is in `docs/user/EVOLVE_FA.md`.
- **Safe by design**: the page only reads. It changes no knowledge, route or setting, and needs no new database migration.

## 0.36.0 - Benchmark Center and Local AI Lab (Part 22)
- **Blind Review for the Model Council** (Part 23, API only for now): compare a council's answers without knowing which model wrote them (shuffled, names removed), record your verdict or ask a judge model, then reveal. A judge model's verdict is the lowest evidence tier and never chooses for you.
- **Model Council safeguards** (Part 23, API only for now): a council now needs a cost preview and your confirmation before it starts, stays under a token cap (and a dollar cap if you set one), sends only redacted text to external models, and respects provider policy and resource limits. Any refusal starts nothing.
- **Model Council judgement** (Part 23, API only for now): every council report now shows how much each kind of evidence counts (a deterministic check outranks a judge model, which is always labelled low confidence), who objected and how many, and the total tokens and cost of the run. When the evidence is not clear the choice stays yours.
- **Model Council policies** (Part 23, API only for now; the page comes later): `quick` (independent answers and a short synthesis), `expert` (independent analyses, a critique round, a synthesis) and `critical` (expert plus deterministic checks, a disagreement report, and you choose the answer). A council never uses two accounts of the same provider.
- **Why this model?** (Part 23): a button under every chat answer chosen by the Auto router opens the router's own record: the route it chose, the mode and policy, the ranked candidates with their evidence, and every route it left out with the reason (budget, capability, unavailable, policy, rate limit). Your prompt text is never part of that record.
- **Routing mode** on the Router settings page: Automatic, Manual policy (Economy, Balanced, Maximum Intelligence) or Classic, with how far the router may go without asking you before it stops (no silent downgrade).
- **Fix**: a price cap set in a policy no longer makes the router stop and ask when it simply picks the cheaper route that fits the cap.
- **Benchmark Center page**: pick an installed Ollama model and a suite, preview the run (cases x repeats = requests), then start it; the list of runs follows their progress. A run shows its scores by domain with the 95% interval, how many samples it has against the minimum the metric needs, speed, stability and the hardware it ran on. A domain with too few samples is labelled **insufficient data** and is never used to rank; there is no overall score anywhere. A run can be compared with the previous run of the same model and suite (or is refused with the differing conditions), two runs can be compared, and a JSON or Markdown report can be downloaded.
- **Local AI Lab page**: installed Ollama models with quantization, disk size, an estimated memory need and capabilities; a **Check load** button that shows the VRAM/RAM verdict and every reason a load is blocked; Load and Unload with a confirmation (the server checks again and never loads two heavy models); a recommendation per task type built only from stored measured results, with its basis (suite, settings, hardware, quantization) and an honest **insufficient data** label when there is not enough; a version comparison of two models and a check of a model id against the model-source policy.
- **Safe by design**: nothing on these pages downloads, installs, pulls or deletes a model. Starting, cancelling, loading and unloading work only from this computer; a phone can look but gets a clear message if it tries to change.

## 0.35.0 - EVOLVE foundation (Part 21)
- **EVOLVE page**: shows whether EVOLVE is on or stopped, the current and recent cycles step by step, the models and tools it found, the three knowledge levels (raw experience count, hypotheses, validated knowledge) and every decision with the evidence behind it. It refreshes by itself and pauses while the tab is hidden.
- **Controls**: Stop all and Resume, start a cycle, approve a waiting step, cancel one experiment, reject an open proposal. Only this computer can change anything; a phone can look but gets a clear message if it tries to change.
- **Safe by design**: a discovered item stays a candidate. Nothing is downloaded, installed or activated from this page, and a stop request always wins.

## 0.34.0 - Remote and mobile access (Part 15)
- **Login for other devices**: a private token (shown once, only a fingerprint is kept) is required for every device except this computer; five wrong tries lock that address for five minutes. The portal refuses to start on a network address without a token and an explicit host list.
- **Safer by default**: from another device, dangerous actions (agent commands, erase, restore, provider accounts, OAuth) are refused unless you allow them in Settings.
- **Phone-friendly**: a menu drawer, 44 px touch targets and scrollable tables on narrow screens, and a new Remote page (status, waiting approvals, interrupted tasks, start a run) with a badge in the top bar.
- **Optional notifications**: enter your own ntfy server (own network only) in Settings to get a short message when an approval is waiting. Nothing is sent unless you set it up.

## 0.33.0 - Desktop app (Part 14)
- **Desktop shell (Tauri v2)**: a Windows window around the local portal. It starts the backend from the portal's `.venv`, waits for `/health`, shows a status page and on failure the reason plus the log path, and stops only the backend it started. An already running portal is reused and left running.
- **Behavior**: one instance only, tray icon (open, status, close-to-tray switch, quit), window size/position remembered, close-to-tray setting (default off).
- **Security**: CSP for the local pages, navigation limited to the local page and `http://127.0.0.1:8765/`, no plugins, no IPC permission.
- **Installer**: `npx tauri build` writes an NSIS setup (per-machine, no updater). It contains only the shell, never the portal, a database, keys or data. `tools\set_desktop_portal_root.bat` tells an installed app where the portal folder is. Guide: `docs/user/DESKTOP_FA.md`.
- Version tools (`check_versions.py`, `bump_version.py`) now cover the desktop files too.

## 0.32.0 - Agent hardening, launcher, release build (Part 13)
- **Agent permission profiles** (`read_only`, `workspace_write` default, `ask_everything`), enforced by the backend and shown in the top bar.
- **File manager operations** in the Agent (copy, move, rename, zip/unzip, delete to the Recycle Bin), each previewed and confirmed, confined to the approved roots, with a zip-bomb guard.
- **Windows services and processes**: read-only listing; start/stop only for an approved catalog and after confirmation.
- **Launcher**: port 8765/5173 checks with a clear message, single-instance guard, PID files, `STOP_EZEE_PORTAL.bat` (stops only what the launcher started), `launcher.log`, optional autostart (`INSTALL_AUTOSTART.bat` / `REMOVE_AUTOSTART.bat`).
- **Optional automatic backup on start** (setting, default off, keeps the newest N copies, separate from manual backups).
- **Single-process mode**: with `EZEE_SERVE_UI=true` the backend serves the built UI at `http://127.0.0.1:8765/`; no Node.js is needed at runtime. Off by default; dev mode is unchanged.
- **Quality gates**: `tools\audit_deps.bat` (pip-audit + npm audit, report only), `docs/development/CI_OPTIONAL.md` (optional GitHub Actions text), and additive database indexes that speed up the usage/budget/cost windows and the Agent history (see `tools\bench_indexes.py`).
- **Release build**: `python tools\build_release.py` runs the checks and writes a clean `EZEE_PORTAL_<version>.zip` (no `.git`, virtualenvs, `node_modules`, databases, logs, exports, secrets or `.env`). `RUN_EZEE_PORTAL_NO_NODE.bat` starts the portal from such a zip. Install guide: `docs/user/INSTALL_FA.md`.

## 0.31.0 - Voice Engine (Part 20)
- Voice conversation on the first page (AI Core): speak, hear the answer, barge-in; no audio is kept on disk. Guide: `docs/user/VOICE_FA.md`.

## 0.30.0 - AI Core (Part 19)
- First page with a real state machine and conversation. Guide: `docs/user/AI_CORE_FA.md`.

## 0.29.0 - Control plane (Part 18)
- Permission, risk and autonomy model, event stream, resource manager and capability registry. Guide: `docs/user/SECURITY_GOVERNANCE_FA.md`.

## 0.28.0 and earlier
- Job runner and orchestrator modes (0.28.0), Git integration (0.27.0), continuity and PROJECT_HANDOFF (0.26.0), manual mode and response import (0.25.0), chat workspace and Prompt Studio (0.24.0), providers, history and budget (0.23.0), dashboard, projects/tasks, settings and first-run wizard (0.22.0), backup/restore (0.21.2), logging and diagnostics (0.21.1), frontend foundation and page migration (0.20.0-0.21.0), config and local API security (0.17.0). See the Status board in `docs/development/MASTER_ROADMAP.md`.
