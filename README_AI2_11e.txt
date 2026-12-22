EZEE AI2.11e overlay: Route planner screen (EN/FA). Needs AI2.5 and AI2.11d. Version stays 0.74.0.
Close the portal on both computers, extract over EZEE PORTAL on both, then run from the project folder:
  python apply_ai2_11e.py
  cd frontend
  npm run build
  npx vitest run
Expected: apply prints OK (also on a second run), build succeeds, vitest all pass.
Then open the menu item "Route planner". Guide: docs\user\COGNITIVE_ROUTER.md
