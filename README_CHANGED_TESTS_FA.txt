EZEE PORTAL — اجرای فقط تست‌های تغییرکرده

این ابزار به‌صورت پیش‌فرض فقط تست مربوط به اصلاح AI2.3 را اجرا می‌کند:
  backend/tests/test_ai2_3_resources.py

نصب:
1) فایل run_changed_tests.py را در ریشه پوشه EZEE PORTAL قرار بده.
2) PowerShell را در همان پوشه باز کن.

اجرای تست‌های همین اصلاح:
  backend\.venv\Scripts\python.exe run_changed_tests.py

اجرای چند فایل تست مشخص:
  backend\.venv\Scripts\python.exe run_changed_tests.py backend\tests\test_ai2_3_resources.py backend\tests\test_ai2_2_runtimes.py

نکته:
- این دستور کل backend/tests را اجرا نمی‌کند.
- فقط فایل‌هایی اجرا می‌شوند که صریحاً به اسکریپت داده شده‌اند.
- برای هر مرحله جدید، نام فایل‌های تست مرتبط را به دستور اضافه کن.
- تست کامل پروژه فقط در زمان انتشار یا تغییرات بزرگ معماری لازم است.
