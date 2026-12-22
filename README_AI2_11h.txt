EZEE AI2.11h overlay: Memory fabric screen (EN/FA). Needs AI2.7 and AI2.11g. Version stays 0.74.0.
Close the portal on both computers, extract over EZEE PORTAL on both, then run from the project folder:
  python apply_ai2_11h.py
  cd frontend
  npm run build
  npx vitest run
Expected: apply prints OK, then "OK: nothing to add" on a second run; build succeeds; vitest all pass (sandbox: 201 files, 1238 tests).
The script also adds any AI2.11a-g screen that is missing from the menu.
Then open the menu item "Memory fabric". Guide: docs\user\MEMORY_FABRIC.md
