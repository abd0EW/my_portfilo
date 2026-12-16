# بورتفوليو Flutter Web

موقع بورتفوليو عربي (RTL) متجاوب مع الموبايل والتابلت والديسكتوب، مبني بـ Flutter.

## الأقسام
Hero، نبذة ومهارات، مشاريع (مع نافذة تفاصيل ومعرض صور)، شهادات (مع تكبير)، تواصل، فوتر.

## التشغيل لأول مرة

الملف ده فيه كود المشروع (`lib/` و`assets/` و`pubspec.yaml`) من غير ملفات الويب الجاهزة، فاعمل الخطوات دي:

```bash
# 1) أنشئ مشروع Flutter فاضي للويب
flutter create portfolio --platforms=web

# 2) انسخ المجلدين والملف ده من الملف المضغوط فوق المشروع الجديد (وافق على الاستبدال)
#    lib/  assets/  pubspec.yaml

# 3) امسح ملف الاختبار الافتراضي لأنه بيشير لكود قديم
rm portfolio/test/widget_test.dart

# 4) شغّل
cd portfolio
flutter pub get
flutter run -d chrome
```

> الخط (Cairo) بيتحمّل من Google Fonts وقت التشغيل، فلازم إنترنت.

## تعديل المحتوى

كل النصوص واللينكات في ملف واحد: `lib/data/portfolio_data.dart`

لازم تراجع:
- `email`: الحالي مجرد مثال، حط إيميلك.
- `whatsapp` و`linkedin` و`github`: حط اللينكات، ولو سيبتها `null` الزرار بيختفي. رقم واتساب بالصيغة الدولية من غير `+` (مثال: `201012345678`).
- `skills`: عدّلها على حسب اللي بتشتغل بيه فعلًا.
- `liveUrl` و`codeUrl` في كل مشروع (اختياري).

لإضافة مشروع جديد: حط صوره في `assets/images/` وأضف عنصر جديد في قائمة `projects`.

## النشر

```bash
flutter build web --release
```

الناتج في `build/web`. ينفع ترفعه على Firebase Hosting أو Netlify أو Vercel.
لو GitHub Pages: `flutter build web --release --base-href "/اسم-الريبو/"`.

لتغيير عنوان الصفحة ووصفها في جوجل، عدّل `web/index.html` (`<title>` و`<meta name="description">`).
