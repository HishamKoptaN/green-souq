# برومبتس صور الإرشادات

هذا الملف يحفظ وصف الصور المطلوبة لشاشات الإرشادات الخمس في تطبيق السوق الأخضر.
لم تُنشأ الصور بعد؛ السبب هو رفض صلاحية التوليد في Google Stitch لهذا الحساب، ثم فشل مولّد الصور الاحتياطي بسبب رصيد OpenCode.

## المشروع المرجعي على Stitch

- اسم المشروع: `Green Souq`
- معرّف المشروع: `13929716244653529059`
- الهوية البصرية: أخضر زمردي `#16834b`، كحلي غامق `#0b2545`، خلفية بيضاء دافئة `#f7f9fb`، لمسة برتقالية `#ea580c`.

## المواصفات العامة لكل الصور

- صورة مستقلة أفقية بنسبة 16:9، ليست واجهة تطبيق.
- بدون أي نص أو حروف أو شعار أو علامة مائية.
- أسلوب متجهي مسطّح عالي الجودة، بعناصر نباتية هندسية بسيطة ومساحات بيضاء متوازنة.

## الشريحة ١ — مرحباً بك في سوق الخضر

المسار المقترح: `assets/onboarding/guidance-1.png`

```text
Standalone illustration image only, not a mobile UI screen, 16:9 landscape, no text, no letters, no words, no app logo, no watermark. Premium modern AgriTech flat-vector style for Green Souq (السوق الأخضر): emerald green #16834b, deep navy #0b2545, warm off-white #f7f9fb background, subtle orange #ea580c accent, soft botanical gradient, clean geometric leaf motifs, balanced centered composition, generous whitespace, ultra-sharp vector finish, no messy realistic photos. Welcoming scene: a friendly farmer and a buyer shaking hands beside a crate of fresh tomatoes and leafy greens, subtle digital network nodes connecting them, warm welcoming mood.
```

## الشريحة ٢ — تصفح المحلات

المسار المقترح: `assets/onboarding/guidance-2.png`

```text
Standalone illustration image only, not a mobile UI screen, 16:9 landscape, no text, no letters, no words, no app logo, no watermark. Premium modern AgriTech flat-vector style for Green Souq (السوق الأخضر): emerald green #16834b, deep navy #0b2545, warm off-white #f7f9fb background, subtle orange #ea580c accent, soft botanical gradient, clean geometric leaf motifs, balanced centered composition, generous whitespace, ultra-sharp vector finish, no messy realistic photos. Browse nearby shops: a row of tidy agricultural supply storefronts with awnings, shelves of seed packets, fertilizer bags and irrigation pipes, a green map pin floating above, simple radar circles.
```

## الشريحة ٣ — استشارة الخبراء

المسار المقترح: `assets/onboarding/guidance-3.png`

```text
Standalone illustration image only, not a mobile UI screen, 16:9 landscape, no text, no letters, no words, no app logo, no watermark. Premium modern AgriTech flat-vector style for Green Souq (السوق الأخضر): emerald green #16834b, deep navy #0b2545, warm off-white #f7f9fb background, subtle orange #ea580c accent, soft botanical gradient, clean geometric leaf motifs, balanced centered composition, generous whitespace, ultra-sharp vector finish, no messy realistic photos. Expert consultation: an agricultural engineer in a neat vest advising a farmer while pointing at a tablet showing crop analytics, floating chat bubbles with small leaf and droplet icons, healthy crops behind them.
```

## الشريحة ٤ — الوظائف والفرص الزراعية

المسار المقترح: `assets/onboarding/guidance-4.png`

```text
Standalone illustration image only, not a mobile UI screen, 16:9 landscape, no text, no letters, no words, no app logo, no watermark. Premium modern AgriTech flat-vector style for Green Souq (السوق الأخضر): emerald green #16834b, deep navy #0b2545, warm off-white #f7f9fb background, subtle orange #ea580c accent, soft botanical gradient, clean geometric leaf motifs, balanced centered composition, generous whitespace, ultra-sharp vector finish, no messy realistic photos. Agricultural jobs: a confident field engineer and a farm worker with tools standing in a sunny crop field, floating job cards with simple check marks and a small briefcase icon, energetic opportunity mood.
```

## الشريحة ٥ — مجتمع المزارعين

المسار المقترح: `assets/onboarding/guidance-5.png`

```text
Standalone illustration image only, not a mobile UI screen, 16:9 landscape, no text, no letters, no words, no app logo, no watermark. Premium modern AgriTech flat-vector style for Green Souq (السوق الأخضر): emerald green #16834b, deep navy #0b2545, warm off-white #f7f9fb background, subtle orange #ea580c accent, soft botanical gradient, clean geometric leaf motifs, balanced centered composition, generous whitespace, ultra-sharp vector finish, no messy realistic photos. Farmer community: a diverse group of farmers sitting in a circle exchanging knowledge around a table with a laptop, baskets of vegetables and shared harvest, subtle network lines linking their speech bubbles.
```

## ملاحظة التنفيذ

بعد توليد الصور، تُحدَّث مسارات `imagePath` و`englishImagePath` في `lib/features/onboarding/data/datasources/onboarding_local_data_source.dart` للإشارة إلى الملفات الجديدة.
