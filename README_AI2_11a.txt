EZEE AI2.11a overlay: Model library screen (EN/FA). Needs AI2.1. Version stays 0.74.0.
Close the portal on both computers, extract over EZEE PORTAL on both, then run from the project folder:
  python apply_ai2_11a.py
  cd frontend
  npm run build
  npx vitest run
Expected: apply prints OK (also on a second run), build succeeds, vitest all pass (sandbox result: 194 files, 1209 tests).
Then open the menu item "Model library": add a folder, scan, search. Guide: docs\user\MODEL_REGISTRY.md
