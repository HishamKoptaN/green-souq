# ADR 0003 — Firebase Auth + Supabase بدون استبدال مصدر الهوية

- الحالة: مقبول (بانتظار تحديد ميزة تحتاج Supabase)
- السياق: السوق الأخضر يستخدم Firebase Auth (Google/email/phone/anonymous)، ثم Laravel يتحقق من Firebase ID token ويصدر Sanctum token. البيانات الأساسية في Laravel/MySQL، وFCM من Firebase، والشكاوى/الاقتراحات من Firestore مع وجود جداول SQL موازية. تم إنشاء مشروعي Supabase `green-souq-dev` و`green-souq-prod`.

## القرار

1. **إبقاء Firebase Auth** كمزود هوية؛ لا نستبدله بـ Supabase Auth.
2. **لا نستبدل Laravel/MySQL** كمصدر حقيقة لبيانات Green Souq الحالية.
3. **Supabase غير موصّل بوقت التشغيل** حالياً. لا `supabase_flutter`, ولا Supabase SDK جديد، ولا secrets في Git.
4. إذا احتجنا Supabase لاحقاً، الخيار الأول هو **Supabase Postgres** لميزة محددة (مع Firebase Auth كمزود هوية)، وليس ترحيل كل المنصة. يحتاج اختيار مصدر الحقيقة وخطة migration.
5. يمكن تقييم **Supabase Storage** بشكل مستقل، و**Supabase Realtime** بشكل مستقل، دون مساس بالمصادقة.
6. إن تم اختيار Supabase Postgres لاحقاً:
   - Flutter `supabase_flutter` **أو** اتصال Laravel `DB_CONNECTION=pgsql` بـ Supabase، وليس كلاهما.
   - Firebase ID token يُستخدم لإصدار Sanctum؛ `firebase_uid` يربط المستخدم.
   - env vars منفصلة للـ dev/prod: `SUPABASE_URL`, `SUPABASE_PUBLISHABLE_KEY`, `SUPABASE_SECRET_KEY`, `SUPABASE_DB_URL`.
   - secrets في GitHub/CI وSupabase، لا داخل الكود أو commits.
   - Migrations + **Row Level Security** + ownership policies + tests + rollback + deploy checks.

## البدائل المرفوضة

- **Supabase Auth بدل Firebase:** يتطلب إعادة كتابة `auth_strategy`, Google/phone/email/anonymous, Firebase↔backend exchange، admin login، FCM linking، user migration، `firebase_uid`, tests، وتشغيل production بلا فائدة إضافية واضحة.
- **Supabase Postgres بدل Laravel/MySQL بالكامل:** لا تحدد ميزة تستفيد، ويزيد مخاطر migration وRLS وperformance وrollback.
- **الاستفادة من المشروع المنشأ دون ADR:** يخلط source-of-truth ويزيد secrets/operational overhead بلا هدف.

## الأثر

- الآن: إنشاء مشروعي Supabase dev/prod فقط؛ **لا تغيير runtime**.
- Flutter auth files (`sign_in`, `auth_bloc`, `token_service`, profile completion, anonymous guest, Google Sign-In) تبقى على Firebase.
- API auth (`AuthController`, `FirebaseUseCases`, `firebase_uid`, Sanctum) يبقى.
- قسما Firestore `complaints/suggestions` المطلوب توحيدهما أفضل ترحيلهما إلى **Laravel + MySQL** الحالية أو Supabase فقط بعد قرار منفصل، ليس عبر Supabase Auth.
- Firebase Hosting failure المعروف هو Firebase Hosting IAM، غير متعلق باختيار Supabase.

## المتابعة

- تحديد ميزة محددة تتجاوز حدود Laravel/MySQL.
- إذا لم تُستخدم Supabase خلال فترة محددة، إغلاق المشروعين (بعد تأكيد المستخدم) لتجنب احتجاز موارد Free plan.
