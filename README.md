# العبقري — Al Abqari (Flutter)

مشروع Flutter عربي. يحتوي على `lib/main.dart` المأخوذ من ملف lib.zip المرسل، مع pubspec وإعداد GitHub Actions لبناء APK.

## البناء عبر GitHub Actions
1. ارفع محتويات هذا المجلد إلى مستودع GitHub جديد، مع الحفاظ على المجلد المخفي `.github`.
2. افتح Actions ثم Build Al Abqari APK.
3. شغّل Run workflow أو ادفع commit جديداً.
4. بعد نجاح المهمة، نزّل Artifact باسم `al-abqari-apk`، فك ضغطه وثبّت `app-release.apk`.

الـ workflow ينشئ ملفات Android باستخدام Flutter في بيئة البناء، ثم يبني APK.
