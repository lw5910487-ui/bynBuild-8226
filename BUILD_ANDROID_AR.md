# بناء تطبيق Android عبر Flutter

هذا المستودع يحتوي على مشروع Flutter في الجذر (`pubspec.yaml` و`lib/main.dart`) حتى تتعرف عليه منصات بناء Flutter.

## بناء APK

```bash
flutter pub get
flutter build apk --release --dart-define=APP_URL=https://YOUR-PUBLISHED-APP.example
```

## تنبيه تشغيل مهم

المشروع الأصلي داخل `webapp/` هو تطبيق React/Vite مع خادم Hono وواجهات tRPC وقاعدة بيانات MySQL. لذلك لا يعمل تسجيل الدخول أو حفظ الطلاب والحضور بمجرد تحويل الواجهة إلى APK. يجب نشر خادم Node.js وقاعدة بيانات MySQL أولاً، ثم وضع رابط الخادم المنشور مكان `APP_URL` عند البناء.

لا تغيّر ملفات المصدر الأصلية داخل `webapp/`؛ تمت إضافتها كما هي من الأرشيف المرفق.
