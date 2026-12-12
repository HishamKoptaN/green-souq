# ADR 0004 — Supabase مصدر الهوية والبيانات، وFirebase للخدمات غير المتعلقة بالمصادقة

- الحالة: مقبول — يستبدل ADR 0003 فيما يخص المصادقة وتخزين بيانات المستخدمين.
- السياق: كان المشروع يعتمد Firebase Auth للتسجيل (بما فيه الزائر) وFirestore لحفظ الملفات الشخصية، مع Laravel/MySQL كمصدر بيانات سابق. قررنا التخلي عن Laravel، وتوحيد هوية المستخدم وبياناته في Supabase.
- الهدف: مصدر واحد للحقيقة للمستخدمين وبياناتهم، وتقليل الاعتماد على طبقتَي مصادقة/قاعدة بيانات منفصلتين.

## القرار

1. **Supabase Auth** هو الحل الوحيد لمصادقة المستخدمين، بما في ذلك تسجيل البريد/كلمة المرور، Google، ودخول الزائر (`signInAnonymously`). لا يُستخدم Firebase Auth في المسارات الجديدة.
2. **Supabase Postgres** هو مخزن بيانات المستخدمين والملفات الشخصية وبقية البيانات العلائقية؛ يُطبَّق عليه `docs/supabase/*.sql` مع تفعيل RLS.
3. **لا يُستخدم Firestore** لتخزين بيانات التطبيق أو ملفات المستخدمين في التصميم الجديد. أي بيانات قديمة في Firestore تُهاجر إلى Supabase أو تُحذف بعد التأكد.
4. **Firebase يبقى للخدمات غير المتعلقة بالمصادقة/البيانات**: Analytics وCrashlytics للمراقبة، ويمكن تقييم FCM/Hosting/Storage حسب الحاجة دون ربطها بهوية التطبيق.
5. **معرف المستخدم** هو `supabase.auth.currentUser.id` (UUID). يُستخدم في جداول Supabase وفي أي ربط مع خدمات Firebase الخارجية، بدل `firebaseUid`.
6. **المفاتيح**: `SUPABASE_URL` و`SUPABASE_ANON_KEY` تُمرَّر عبر `--dart-define`؛ لا تُخزَّن في المستودع. مفتاح `service_role` يبقى في الخادم فقط عند الحاجة.
7. **حالة التنفيذ**: هذا القرار يحدد الاتجاه؛ تحويل الشاشات والريبوِهات الفعلية يتطلب إنشاء مشروع Supabase وتمرير المفاتيح وتطبيق المخطط، وسيتم على مراحل منفصلة.

## الآثار

- تُستبدل `FirebaseAuth` و`TokenService` واستبدال التوكن عبر الـ backend بمصدر جلسة Supabase واحد.
- تُحدَّث `AuthRepo` و`SignInBloc` و`SignUpRepo` و`ProfileRepoImpl` لقراءة/kتابة Supabase، مع حذف مسارات Firebase Auth/Firestore القديمة بعد اكتمال الهجرة.
- اختبارات المصادقة والملف الشخصي تُعاد كتابتها على Supabase mock بدل Firebase mock.
- Firebase Analytics/Crashlytics تبقى مُفعّلة في `main.dart`؛ لا تُربط بجلسة المستخدم.

## البدائل المرفوضة

- Firebase Auth + Supabase Auth معاً: يخلق هويتين وسجلات مكررة وارتباكاً في الصلاحيات.
- Firestore مع Supabase للبيانات العلائقية: يكرر تخزين بيانات المستخدم ويزيد تكلفة المزامنة.
- إبقاء Laravel/MySQL كمصدر هوية: خارج نطاق القرار الحالي.

## ملاحظة تنفيذية — تدوير Personal Access Token

- دُوِّر توكن الوصول الشخصي بعد ظهوره في المحادثة: أُلغي التوكن المكشوف (`main`) وتوكن وسيط ناقص النطاق.
- التوكن الحالي بنطاق المنظمة (`opencode-mcp-renewed`، وصول كامل، ينتهي 12 Mar 2027) ويُخزَّن محلياً فقط في `~/.config/opencode/secrets/` بصلاحيات 600، ولا يُكتب في أي مستودع؛ التوكن القديم (`opencode-mcp-org`) حُذف نهائياً.
- يُستخدم التوكن عبر MCP كترويسة `Authorization` (بدون OAuth/متصفح) وعبر Management API عند الحاجة.

## ملاحظة تنفيذية — الدخول عبر Google (OAuth)

- **المصدر:** Supabase Auth هو الذي يتحقق من هوية Google، سواء عبر `signInWithOAuth` على الويب أو `signInWithIdToken` على الأجهزة (`google_sign_in` الأصلي).
- **الإعداد الإلزامي على كل مشروع Supabase (dev وprod):**
  1. تفعيل مزوّد `Google` في `Authentication → Sign In / Providers` وإدخال Client ID وClient Secret الخاص بالبيئة. Client ID يؤخذ من `DevEnv.clientId` / `ProdEnv.clientId` والسرّ من Google Cloud Console فقط — **لا يُكتب في المستودع ولا في ملفات `.env`**.
  2. تفعيل `Skip nonce checks` لأن مكتبة `google_sign_in` لا تمرّر nonce عند استخدام مسار ID token على الأجهزة.
  3. `Site URL` = رابط التطبيق المنشور (`https://greensoouq-dev.web.app` / `https://green-soouq.web.app`)، مع إضافة الرابط نفسه بنمط `https://…/**` إلى `Redirect URLs`.
- **إعداد Google Cloud المقابل:** في عميل الويب من نوع Web application تُسجَّل عناوين:
  - `https://<project-ref>.supabase.co/auth/v1/callback` كـ Authorized redirect URI.
  - رابط التطبيق المنشور كـ Authorized JavaScript origin.
- **خطأ متوقع عند غياب الإعداد:** `{ "code": 400, "error_code": "validation_failed", "msg": "Unsupported provider: provider is not enabled" }` من `/auth/v1/authorize` يعني أن المزوّد غير مُفعّل في Supabase؛ و`redirect_uri_mismatch` من Google يعني أن callback غير مسجّل في عميل Google.
- **التدوير:** عند فقدان سرّ Google (الكونسول لا يعرض الأسرار القديمة) يُنشأ سرّ جديد، يُحدَّث في Supabase، ثم يُعطَّل ويُحذف السرّ القديم بعد التحقق من عمل المسار الجديد. الكود يمرّر `redirectTo` صريحاً من البيئة (`oauthRedirectUrl`) حتى لا يعتمد على `Site URL` وحده.

## المرجع

- ADR 0003 (مستبدل جزئياً، توثيق تاريخي): `docs/adr/0003-supabase-vs-firebase-auth.md`.
- قواعد المشروع: Firebase/Supabase فقط للميزات الجديدة؛ لا Laravel.
