# BLACK CENTER — Cloudflare Pages + D1

## ما الذي يفعله هذا الإصدار؟
- صفحة عامة يسجل منها الزبون اسمه ورقم هاتفه.
- تخزين التسجيلات مركزياً في Cloudflare D1.
- لوحة حلاق محمية برمز محفوظ كـ Cloudflare Secret، وليس داخل HTML.
- تحديث لوحة الحلاق تلقائياً كل 4 ثوانٍ؛ هذا تحديث دوري سريع وليس WebSocket لحظياً.
- إدارة الزبائن والزيارات المدفوعة والمجانية والدور.

## قبل النشر
1. افتح Cloudflare Dashboard ثم Workers & Pages وأنشئ Pages project من Git repository.
2. ارفع محتويات هذا المجلد إلى GitHub repository واربطه بالمشروع. اترك Build command فارغاً، واجعل output directory `public`.
3. أنشئ D1 database باسم `black-center-db` من Workers & Pages > D1.
4. افتح D1 Console ونفّذ محتوى `schema.sql`.
5. في Pages project > Settings > Bindings أضف D1 database binding:
   - Variable name: `DB`
   - Database: `black-center-db`
6. في Pages project > Settings > Variables and Secrets أضف Secrets:
   - `BARBER_PIN`: رمز الحلاق، اختر رمزاً قوياً لا يقل عن 10 خانات.
   - `SESSION_SECRET`: قيمة عشوائية طويلة جداً (32 بايت أو أكثر).
7. احفظ ثم أعد نشر Pages project حتى تتفعل الـ bindings والـ secrets.
8. افتح رابط الموقع، سجّل زبوناً من هاتف، ثم افتح «لوحة الحلاق» وسجّل الدخول. يجب أن يظهر الزبون خلال 4 ثوانٍ تقريباً.

## ملاحظات مهمة
- لا تضع `BARBER_PIN` أو `SESSION_SECRET` في ملفات HTML أو Git.
- هذا المشروع لا ينقل بيانات `localStorage` القديمة تلقائياً. صدّر نسخة احتياطية من النسخة القديمة واطلب ترحيلها قبل حذفها؛ لا ترفع نسخة JSON عامة على الموقع.
- التسجيل العام يمنع تكرار رقم الهاتف. أضف Cloudflare Turnstile أو Rate Limiting قبل فتح التسجيل للعامة لتقليل التسجيلات الآلية.
- رمز الحلاق مشترك واحد حالياً. إذا احتجت عدة حلاقين وصلاحيات منفصلة، نضيف حسابات مستخدمين.
- النسخة الحالية تحدّث اللوحة كل 4 ثوانٍ عبر polling. يمكن تطويرها لاحقاً إلى WebSocket/Realtime إذا احتجت بثاً فورياً فعلياً.
- لا أستطيع ربط المشروع بحساب Cloudflare أو نشره دون وصول/إجراء من حسابك.

## الملفات
- `public/index.html`: الواجهة العربية.
- `functions/api/[[path]].js`: API الخاص بالتسجيل ولوحة الحلاق.
- `schema.sql`: بنية قاعدة البيانات.
- `wrangler.toml`: إعداد Pages وD1 (للاستخدام عبر Wrangler؛ استبدل database_id إذا اخترت النشر بهذه الطريقة).
