# ADR 0003 — Firebase Auth + Supabase بدون استبدال مصدر الهوية

- الحالة: مقبول — Supabase Posts additive للمنشورات الاجتماعية + likes عبر `POSTS_DRIVER=supabase`.
- السياق: السوق الأخضر يستخدم Firebase Auth (Google/email/phone/anonymous)، ثم Laravel يتحقق من Firebase ID token ويصدر Sanctum token. البيانات الأساسية في Laravel/MySQL، وFCM من Firebase، والشكاوى/الاقتراحات من Firestore مع وجود جداول SQL موازية. تم إنشاء مشروعي Supabase `green-souq-dev` و`green-souq-prod`.

## القرار

1. **إبقاء Firebase Auth** كمزود هوية؛ لا نستبدله بـ Supabase Auth.
2. **لا نستبدل Laravel/MySQL** كمصدر حقيقة لبيانات Green Souq الحالية.
3. **Supabase Postgres للمنشورات الاجتماعية + likes فقط**، خلف feature flag `POSTS_DRIVER=supabase`. القيمة الافتراضية `POSTS_DRIVER=laravel` تبقى. Flutter لا يستخدم `supabase_flutter`، ولا `secret key` في Flutter، ولا secrets في Git.
4. **Laravel هو BFF**: `SupabasePostsRepository` يستخدم server-side `SUPABASE_URL`, `SUPABASE_SECRET_KEY`, `SUPABASE_TIMEOUT`. Firebase ID token → Sanctum authentication يبقى كما هو؛ `user_id` يربط Laravel user بصفوف Supabase. لا نستخدم Supabase Auth.
5. **Schema:** `supabase_posts`, `supabase_post_likes`, atomic `toggle_supabase_post_like`, indexes، **RLS enabled + forced**، no `anon/authenticated` grants، `service_role` server-only. Migration: `supabase/migrations/20261209000000_supabase_posts.sql`. Dev `green-souq-dev` migration + transaction rollback test تم؛ prod لم يُلمس.
6. **Contracts:** `/api/*`, `/api/v1/*`, Flutter `PostsApi`, `PostModel`, `PostableModel`, likes payload, pagination shape تبقى. Supabase driver يدعم **social posts + existing media references + likes + pagination + delete**، ليس event/poll/news.
7. **ليس في النطاق حالياً:** Supabase Auth، Supabase Storage uploads، comments/shares/hides/reports migration، show/update routing، migration كل Laravel/MySQL، Firestore `complaints/suggestions`. **Supabase Realtime** يمكن تقييمه منفصلاً.

## البدائل المرفوضة

- **Supabase Auth بدل Firebase:** يتطلب إعادة كتابة `auth_strategy`, Google/phone/email/anonymous, Firebase↔backend exchange، admin login، FCM linking، user migration، `firebase_uid`, tests، وتشغيل production بلا فائدة إضافية واضحة.
- **Supabase Postgres بدل Laravel/MySQL بالكامل:** لا تحدد ميزة تستفيد، ويزيد مخاطر migration وRLS وperformance وrollback.
- **الاستفادة من المشروع المنشأ دون ADR:** يخلط source-of-truth ويزيد secrets/operational overhead بلا هدف.

## الأثر

- Flutter auth files (`sign_in`, `auth_bloc`, `token_service`, profile completion, anonymous guest, Google Sign-In) تبقى على Firebase.
- API auth (`AuthController`, `FirebaseUseCases`, `firebase_uid`, Sanctum) يبقى.
- مشروعا Supabase `green-souq-dev`, `green-souq-prod` موجودان؛ هذا التغيير يضيف backend code + migration + tests + flag ولا يفعّل prod.
- Flutter لا يتغير لأن Laravel يحافظ على نفس API output. Runtime activation: `POSTS_DRIVER=supabase`, Supabase URL/secret، apply migration على Supabase project المختار، integration test، deploy checks. **لا تُخلط posts قديمة Laravel مع posts جديدة Supabase** بدون migration وقرار rollback.
- Firebase Hosting failure المعروف هو Firebase Hosting IAM، غير متعلق باختيار Supabase.

## المتابعة

- تحديد ميزة محددة تتجاوز حدود Laravel/MySQL.
- إذا لم تُستخدم Supabase خلال فترة محددة، إغلاق المشروعين (بعد تأكيد المستخدم) لتجنب احتجاز موارد Free plan.
