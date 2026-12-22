EZEE AI2.11l overlay: design tokens for the AI2 screens (W12). Needs AI2.11k. Version stays 0.74.0.
The screens used an undefined --warn colour, so warnings ignored the theme. They now use --warning and --border.
Close the portal, extract over EZEE PORTAL, then from the project folder:
  backend\.venv\Scripts\python.exe apply_ai2_11l.py
  cd frontend
  npm run build
  npx vitest run
Then look at Model library and Runtimes in dark and light themes.
