# إعداد Cloudinary

الوسائط (الصور/الملفات/الفيديو) تُخزَّن في Cloudinary. لا يُستخدم Firebase Storage ولا Supabase Storage لذلك.

## المتغيرات المطلوبة

| المتغير | الوصف |
|---|---|
| `CLOUDINARY_CLOUD_NAME` | اسم الـ cloud في Cloudinary |
| `CLOUDINARY_UPLOAD_PRESET` | Preset للرفع غير المُوقّع (Unsigned) |

تُقرأ هذه القيم في التطبيق عبر `String.fromEnvironment`، لذا يجب تمريرها وقت البناء بـ `--dart-define`.

## البناء محليًا

```bash
export CLOUDINARY_CLOUD_NAME="..."
export CLOUDINARY_UPLOAD_PRESET="..."
./scripts/build_web.sh dev
```

## GitHub Actions

أضف المتغيرين كـ repository variables (أو secrets) في GitHub، ومرّرهما إلى خطوة البناء عبر المتغيرات البيئية:

```yaml
env:
  CLOUDINARY_CLOUD_NAME: ${{ vars.CLOUDINARY_CLOUD_NAME }}
  CLOUDINARY_UPLOAD_PRESET: ${{ vars.CLOUDINARY_UPLOAD_PRESET }}
```

لا تخزّن القيم داخل المستودع.

## تحويلات العرض

بعد الرفع يُحفظ الرابط مع تحويلات العرض `f_auto,q_auto,w_400`. الملف الأصلي يبقى في Cloudinary؛ يمكن لاحقًا تغيير العرض/الصيغة من الرابط دون إعادة رفع.

تحويل `f_auto` يؤثر في نسخة العرض المُسلَّمة للمتصفح فقط، ولا يغيّر صيغة الملف المخزّن ولا حجمه على الخطة المجانية.

## هيكل المجلدات

لكل مشروع مجلد باسمه في Cloudinary، وبداخله مجلدان لبيئتي التشغيل:

| البيئة | بنية المجلد |
|---|---|
| `dev` | `green-souq/dev/<المسار النسبي>` |
| `prod` | `green-souq/prod/<المسار النسبي>` |

مثال على صورة بروفايل في بيئة التطوير: `green-souq/dev/avatars/...`.

يُبنى هذا المسار تلقائيًا في `CloudinaryUploader` من اسم المشروع `green-souq` وقيمة `envName` في إعدادات البيئة (`dev` أو `prod`)، ثم يُمرَّر كمعامل `folder` عند الرفع. أي مسار نسبي يرسله المستدعي (مثل `avatars`) يبقى كما هو داخل مجلد البيئة.

## تخزين الصور بصيغة WebP

لتخزين الملف نفسه بصيغة WebP (وليس نسخة العرض فقط) يجب ضبط تحويل إدخال على الـ preset نفسه، لأن الرفع غير الموقّع يرفض معامل `transformation` القادم من التطبيق.

الخطوات في لوحة تحكم Cloudinary:

1. افتح إعدادات الرفع (Upload) ثم اختر الـ preset المستخدم `green_souq_unsigned`.
2. ضع في حقل تحويل الإدخال (Incoming transformation) القيمة التالية:

```text
c_limit,w_1600,f_webp,q_80
```

3. احفظ إعدادات الـ preset.

بهذا تُحدَّد أبعاد الصور الكبيرة عند 1600 بكسل كحد أقصى وتُخزَّن بصيغة WebP بجودة 80، فيقل حجم كل صورة مخزنة على الخطة المجانية. تحقق بعد التطبيق من أن رد الرفع يحتوي على `"format": "webp"`.

ملحوظة: إذا لزم الاحتفاظ بحركة الصور المتحركة أضف العلم `fl_awebp` إلى سلسلة التحويل.
