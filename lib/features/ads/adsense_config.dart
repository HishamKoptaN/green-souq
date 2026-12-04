/// إعدادات Google AdSense للويب — إعلانات حقيقية وصديقة للمستخدم.
///
/// لا تُضمّن أي أسرار؛ معرّف الناشر (Publisher ID) عام وموجود أيضاً في
/// `web/ads.txt` ووسم `google-adsense-account`. يمكن تجاوز القيم عبر
/// `--dart-define` دون تغيير الكود.
library;

/// معرّف الناشر. افتراضياً المعرّف العام للسوق الأخضر.
const String kAdSenseClient = String.fromEnvironment(
  'ADSENSE_CLIENT',
  defaultValue: 'ca-pub-6433776359670248',
);

/// معرّف الوحدة الإعلانية (Ad slot). إن كان فارغاً لا يُعرض أي إعلان.
const String kAdSenseDefaultSlot = String.fromEnvironment('ADSENSE_SLOT');

/// وضع الاختبار: يطلب إعلانات اختبار من AdSense بدل إعلانات حقيقية.
const bool kAdSenseTestMode = bool.fromEnvironment('ADSENSE_TEST_MODE');

/// تفعيل/تعطيل إعلانات AdSense على الويب.
const bool kAdSenseWebEnabled = bool.fromEnvironment(
  'ADSENSE_WEB_ENABLED',
  defaultValue: true,
);

/// هل تم قبول الموقع في AdSense؟ إن لم يُقبل بعد، نعتمد منصة ثانية في الاختبار.
const bool kAdSenseApproved = bool.fromEnvironment('ADSENSE_APPROVED');

// ---------------------------------------------------------------------------
// منصة إعلانية ثانية بجانب AdSense (Adsterra) — للاختبار أثناء انتظار القبول.
// ---------------------------------------------------------------------------

/// مفتاح وحدة Adsterra (`adKey`). إن كان فارغاً لا تُعرض منصة ثانية.
const String kAdsterraAdKey = String.fromEnvironment('ADSTERRA_AD_KEY');
