EZEE AI2.11d overlay: Observability screen (EN/FA). Needs AI2.4 and AI2.11c. Version stays 0.74.0.
Close the portal on both computers, extract over EZEE PORTAL on both, then run from the project folder:
  python apply_ai2_11d.py
  cd frontend
  npm run build
  npx vitest run
Expected: apply prints OK (also on a second run), build succeeds, vitest all pass.
Then open the menu item "Observability". Guide: docs\user\OBSERVABILITY.md
