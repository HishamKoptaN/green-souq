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
