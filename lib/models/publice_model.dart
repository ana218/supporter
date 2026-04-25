class NewsModel {
  final String? title;
  final String? userName;
  final DateTime? date;
  final String? content;
  final List<String>? tags;
  final String? image;
  final List<String>? category;

  NewsModel({
    this.title,
    this.userName,
    this.date,
    this.content,
    this.tags,
    this.image,
    this.category,
  });
}

final List<NewsModel> newsList = [
  NewsModel(
    title: "Flutter Update Released",
    userName: "Ahmed Ali",
    date: DateTime.now(),
    content: "تم إطلاق تحديث جديد للتطبيق مع تحسينات كبيرة في الأداء.",
    tags: ["#Update", "#Flutter"],
    image: "https://images.unsplash.com/photo-1518770660439-4636190af475",
    category: ["Flutter", "News"],
  ),
  NewsModel(
    title: "Big Match Tonight",
    userName: "Sara Mohamed",
    date: DateTime.now(),
    content: "مباراة قوية اليوم في الدوري وسط ترقب الجماهير.",
    tags: ["#Football", "#Match"],
    image: "https://images.unsplash.com/photo-1574629810360-7efbbe195018",
    category: ["football", "News"],
  ),
  NewsModel(
    title: "Flutter State Management",
    userName: "Omar Hassan",
    date: DateTime.now(),
    content: "شرح جديد لإدارة الحالة باستخدام Cubit و Bloc.",
    tags: ["#Cubit", "#Bloc"],
    image: "https://images.unsplash.com/photo-1555066931-4365d14bab8c",
    category: ["Flutter"],
  ),
  NewsModel(
    title: "Summer Transfers",
    userName: "Mona Adel",
    date: DateTime.now(),
    content: "آخر أخبار الانتقالات الصيفية وتحركات الأندية.",
    tags: ["#Transfer"],
    image: "https://images.unsplash.com/photo-1431324155629-1a6deb1dec8d",
    category: ["football", "News"],
  ),
  NewsModel(
    title: "Top Flutter Packages",
    userName: "Youssef Samy",
    date: DateTime.now(),
    content: "أفضل Packages لتسريع تطوير التطبيقات.",
    tags: ["#Packages"],
    image: "https://images.unsplash.com/photo-1516321318423-f06f85e504b3",
    category: ["Flutter"],
  ),
  NewsModel(
    title: "Breaking News Today",
    userName: "Nour Khaled",
    date: DateTime.now(),
    content: "عاجل: أحداث جديدة اليوم تثير اهتمام الجميع.",
    tags: ["#Breaking"],
    image: "https://images.unsplash.com/photo-1504711434969-e33886168f5c",
    category: ["News"],
  ),
  NewsModel(
    title: "Yesterday Match Results",
    userName: "Khaled Fathy",
    date: DateTime.now(),
    content: "نتائج مباريات الأمس في مختلف البطولات.",
    tags: ["#Results"],
    image: "https://images.unsplash.com/photo-1543357480-c60d40007a3f",
    category: ["football"],
  ),
  NewsModel(
    title: "Flutter vs Native",
    userName: "Laila Mostafa",
    date: DateTime.now(),
    content: "مقارنة شاملة بين Flutter و Native Development.",
    tags: ["#Compare"],
    image: "https://images.unsplash.com/photo-1498050108023-c5249f4df085",
    category: ["Flutter", "News"],
  ),
  NewsModel(
    title: "Coach Statement",
    userName: "Tamer Nabil",
    date: DateTime.now(),
    content: "تصريحات مدرب الفريق بعد المباراة الأخيرة.",
    tags: ["#Coach"],
    image: "https://images.unsplash.com/photo-1522778119026-d647f0596c20",
    category: ["football"],
  ),
  NewsModel(
    title: "Weekly Tech Highlights",
    userName: "Heba Wael",
    date: DateTime.now(),
    content: "أهم الأخبار التقنية لهذا الأسبوع.",
    tags: ["#Tech"],
    image: "https://images.unsplash.com/photo-1519389950473-47ba0277781c",
    category: ["News", "Flutter"],
  ),
];
