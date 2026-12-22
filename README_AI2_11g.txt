EZEE AI2.11g overlay: Learning lab screen (EN/FA). Needs AI2.8 and AI2.11f. Version stays 0.74.0.
Close the portal on both computers, extract over EZEE PORTAL on both, then run from the project folder:
  python apply_ai2_11g.py
  cd frontend
  npm run build
  npx vitest run
Expected: apply prints OK (also on a second run), build succeeds, vitest all pass.
Then open the menu item "Learning lab".
