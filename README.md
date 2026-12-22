# EZEE PORTAL

EZEE PORTAL is a local-first modular assistant platform (FastAPI + SQLite backend, React + TypeScript + Vite frontend, local AI through Ollama). The current source snapshot is **0.74.0 (Parts 0-13 and 18-20 done; Part 14 desktop app in verification)**.

## Continuing the project (humans and AI assistants)

Single entry point: **`docs/development/MASTER_ROADMAP.md`** (rules, decisions, status board, log protocol). Work is split into numbered parts (`docs/development/parts/`, 0-26 and R), each with checkpoints that are built and tested one at a time. The architecture for Parts 18-26 (EVOLVE) is `docs/architecture/EVOLVE_ARCHITECTURE.md`.

```powershell
python tools\roadmap_status.py             # progress and next task
python tools\check_versions.py             # version identical everywhere
python tools\check_roadmap_consistency.py  # roadmap files consistent
```

## Quick start (Windows)

### Backend

```powershell
cd C:\EZEE PORTAL\backend
py -3.11 -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install --upgrade pip
pip install -e ".[dev]"   # reproducible: run tools\freeze_constraints.bat once, then use  -c constraints.txt
$env:EZEE_DATA_DIR = "D:\EZEE PORTAL DATA"
uvicorn ezee_portal.main:app --reload --host 127.0.0.1 --port 8765
```

Open `http://127.0.0.1:8765/health`. Tests: `.\.venv\Scripts\python.exe -m pytest -q`.

### Frontend

```powershell
cd C:\EZEE PORTAL\frontend
npm install
npm run dev      # UI on http://127.0.0.1:5173
npm test         # Vitest
npm run build
```

Or use `START_EZEE_PORTAL.bat`. Commit `frontend/package-lock.json` after `npm install`.

### Release build (no Node at runtime)

```powershell
cd C:\EZEE PORTAL\frontend ; npm run build      # a fresh frontend\dist is packaged
cd C:\EZEE PORTAL ; python tools\build_release.py  # checks, then exports\EZEE_PORTAL_<version>.zip (+ .sha256)
```

The zip holds the source tree and the built UI, never `.git`, virtualenvs, `node_modules`, databases, logs, `.env` or exports. On the target PC extract it and run `RUN_EZEE_PORTAL_NO_NODE.bat` (backend only, `EZEE_SERVE_UI=true`). Guide: `docs/user/INSTALL_FA.md`; changes: `CHANGELOG.md`.

## Data and security defaults

- Backend binds to `127.0.0.1` by default. Do not expose it directly to the internet.
- Keep persistent user data outside the application directory (default `D:\EZEE PORTAL DATA`).
- Secrets live only in the Windows Credential Manager; never in source files, logs or exports.
- Destructive, privileged and externally visible operations require explicit approval (preview, confirmation, execute).
- Account switching must not be used to evade provider usage limits.

## Repository map

- `backend/src/ezee_portal/` active Python package; `backend/tests/` regression suite
- `frontend/src/` React/Vite app (pages, lib, shell, i18n EN/FA)
- `docs/development/` roadmap, parts, engineering rules, audit of 0.16.13
- `docs/architecture/` architecture, decisions (ADR), security, data/backup, EVOLVE, change log
- `docs/history/BUILD_REPORTS.md` one entry per finished checkpoint
- `docs/user/` Persian user guides; `LOCAL_MODELS_GUIDE_FA.md` local model setup
- `tools/` version/roadmap checks, `build_release.py` and helper scripts; `portal_extractor.py` project export helper

<!-- ENV-VARS -->
## Environment variables
All optional. Real values are read at run time; `.env.example` shows the defaults.

| Variable | Default | Purpose |
|---|---|---|
| `EZEE_ENV` | `development` | `development` or `test` (`test` also allows the `testserver` Host) |
| `EZEE_DATA_DIR` | `D:\EZEE PORTAL DATA` if drive D: exists, else `%LOCALAPPDATA%\EZEE PORTAL DATA` | Database and app data folder |
| `EZEE_WORKSPACE_ROOT` | project root | Folder the Agent, Git and Continuity features are confined to |
| `EZEE_OLLAMA_URL` | `http://127.0.0.1:11434` | Local Ollama address |
| `EZEE_COMFYUI_URL` | `http://127.0.0.1:8188` | ComfyUI API address |
| `EZEE_COMFYUI_ROOT` | not set | ComfyUI install folder |
| `EZEE_ALLOWED_HOSTS` | `127.0.0.1,localhost` | Accepted Host headers (comma list); others get HTTP 400 |
| `EZEE_ALLOWED_ORIGINS` | localhost/127.0.0.1 on ports 5173 and 4173 | CORS origins (comma list) |
| `EZEE_REQUIRE_CLIENT_HEADER` | `true` | Unless set to false, POST/PUT/PATCH/DELETE need `X-EZEE-Client: portal` (speed bump, not authentication; see `docs/architecture/SECURITY.md`) |
| `EZEE_SERVE_UI` | `false` | `true` (or 1/yes/on): the backend serves the built `frontend/dist` at `/` (single process, no Node at runtime; Part 13c.1). Dev mode is unchanged when off |
| `EZEE_UI_DIST` | `frontend/dist` | Folder holding the built UI (only used when `EZEE_SERVE_UI` is on) |
| `EZEE_EVENT_BUS_RETENTION_DAYS` | `90` | Legacy EventBus retention |
| `EZEE_EVENT_BUS_MAX_ROWS` | `10000` | Legacy EventBus row cap |
| `EZEE_LOG_LEVEL` | `INFO` | DEBUG / INFO / WARNING / ERROR. JSON-lines log at `{data_dir}\logs\ezee_portal.log` (rotating 5 MB x 5, secrets redacted); every response carries `X-Request-ID` |
