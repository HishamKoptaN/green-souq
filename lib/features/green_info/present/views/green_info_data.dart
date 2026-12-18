class GreenInfoItem {
  const GreenInfoItem({
    required this.name,
    required this.category,
    required this.bestSeason,
    required this.watering,
    required this.notes,
  });
  final String name;
  final String category;
  final String bestSeason;
  final String watering;
  final String notes;
}

const greenInfoItems = <GreenInfoItem>[
  GreenInfoItem(name: 'طماطم', category: 'خضروات', bestSeason: 'أغسطس - أكتوبر (شتوي) / يناير - فبراير (صيفي)', watering: 'منتظم، تجنب الغمر', notes: 'تحتاج دعمًا وتسميدًا متوازنًا (NPK) مع كالسيوم لمنع عفن الطرف الزهري.'),
  GreenInfoItem(name: 'خيار', category: 'خضروات', bestSeason: 'فبراير - أبريل / أغسطس - سبتمبر', watering: 'متكرر بكميات معتدلة', notes: 'يفضل تربة خفيفة جيدة الصرف ودرجات حرارة معتدلة.'),
  GreenInfoItem(name: 'بطاطس', category: 'خضروات', bestSeason: 'يناير - فبراير (صيفي) / أكتوبر (نيلي)', watering: 'منتظم خاصة عند تكوين الدرنات', notes: 'تحتاج تربة مفككة وتجنب الري قبل الحصاد بفترة.'),
  GreenInfoItem(name: 'بصل', category: 'خضروات', bestSeason: 'أكتوبر - ديسمبر', watering: 'معتدل ويقل قبل الحصاد', notes: 'التحجيم يعتمد على طول النهار والتسميد الفوسفاتي المبكر.'),
  GreenInfoItem(name: 'قمح', category: 'محاصيل', bestSeason: 'نوفمبر - ديسمبر', watering: '3-5 ريات حسب التربة', notes: 'أهم رية هي رية المحاياة بعد 20-25 يوم من الزراعة.'),
  GreenInfoItem(name: 'ذرة', category: 'محاصيل', bestSeason: 'مايو - يونيو (صيفي) / يوليو - أغسطس (نيلي)', watering: 'منتظم، حساس للعطش وقت التزهير', notes: 'تحتاج نيتروجين مرتفع ومتابعة دودة الحشد.'),
  GreenInfoItem(name: 'مانجو', category: 'فاكهة', bestSeason: 'مارس - أبريل (شتلات)', watering: 'متباعد للأشجار المثمرة', notes: 'تمنع الري أثناء التزهير لتحسين العقد وتقليل الخلفة.'),
  GreenInfoItem(name: 'موالح', category: 'فاكهة', bestSeason: 'فبراير - أبريل / سبتمبر - أكتوبر', watering: 'منتظم حسب العمر والتربة', notes: 'الحديد والزنك مهمان؛ تجنب ملوحة الماء والتربة.'),
  GreenInfoItem(name: 'زيتون', category: 'فاكهة', bestSeason: 'فبراير - مارس', watering: 'قليل إلى متوسط، يتحمل الجفاف', notes: 'التقليم السنوي يحسن الإنتاج وجودة الزيت.'),
  GreenInfoItem(name: 'ريحان', category: 'نباتات طبية/عطرية', bestSeason: 'فبراير - أبريل', watering: 'خفيف منتظم', notes: 'يفضل شمس كاملة وقص دوري لتشجيع النمو.'),
  GreenInfoItem(name: 'نعناع', category: 'نباتات طبية/عطرية', bestSeason: 'مارس - أبريل', watering: 'محب للرطوبة بدون إغراق', notes: 'ينمو بسرعة ويفضل زراعته في أحواض منفصلة.'),
  GreenInfoItem(name: 'نخيل بلح', category: 'فاكهة', bestSeason: 'فبراير - مايو (فسائل)', watering: 'عميق ومتباعد', notes: 'يحتاج تلقيح يدوي وتحكم في الرطوبة وقت الجني.'),
];