# برومبتس صور الإرشادات

هذا الملف يحفظ برومبتس جاهزة لصور الإرشادات الخمس في السوق الأخضر.

## الحالة الحالية

- الكود يستخدم حالياً صور `slide-1..5.jpg` الموجودة في `assets/onboarding/` و`assets/onboarding/en/`.
- شاشة التعليمات موحّدة مع مصدر Onboarding وتدعم AR/EN والوصف.
- لم تُولّد صور Stitch جديدة بعد بسبب رفض صلاحية MCP ثم نقص رصيد المولّد.

## مرجع Stitch

- المشروع: `Green Souq`
- المعرّف: `13929716244653529059`
- الألوان: `#16834b` `#0b2545` `#f7f9fb` `#ea580c`

## مواصفات عامة

- صورة مستقلة 16:9، بدون نص/شعار/علامة مائية.
- أسلوب AgriTech متجهي مسطح، نظيف، بمساحات بيضاء.

## البرومبتس

استخدم نفس القالب لكل صورة، وغيّر المشهد فقط:

```text
Standalone illustration image only, not a mobile UI screen, 16:9 landscape, no text, no letters, no words, no app logo, no watermark. Premium modern AgriTech flat-vector style for Green Souq (السوق الأخضر): emerald green #16834b, deep navy #0b2545, warm off-white #f7f9fb background, subtle orange #ea580c accent, soft botanical gradient, clean geometric leaf motifs, balanced centered composition, generous whitespace, ultra-sharp vector finish, no messy realistic photos.
```

| الشريحة | المسار المقترح | المشهد |
|---|---|---|
| 1 مرحباً بك | `assets/onboarding/guidance-1.png` | مزارع ومشتري يتصافحان بجانب صندوق خضار طازجة مع عقد شبكة رقمية خفيفة. |
| 2 تصفح المحلات | `assets/onboarding/guidance-2.png` | واجهات محلات زراعية مرتبة وبذور/أسمدة/ري مع دبوس خريطة ودوائر رادار. |
| 3 استشارة الخبراء | `assets/onboarding/guidance-3.png` | مهندس زراعي يشرح لمزارع عبر جهاز لوحي وتحليلات محصول وفقاعات دردشة. |
| 4 فرص العمل | `assets/onboarding/guidance-4.png` | مهندس ميداني وعامل مزرعة في حقل مع بطاقات وظائف وعلامات صح. |
| 5 مجتمع المزارعين | `assets/onboarding/guidance-5.png` | مجموعة مزارعين تتبادل الخبرة حول طاولة ومحصول مشترك وخطوط تواصل. |

## عند توفر الصور

- استبدل ملفات `slide-*.jpg` (أو أضف `guidance-*` وحدث المسارات) في:
  `lib/features/onboarding/data/datasources/onboarding_local_data_source.dart`
