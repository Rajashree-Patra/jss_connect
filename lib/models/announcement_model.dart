class Announcement {
  final String title;
  final String description;
  final String date;
  final String category;
  final String? linkUrl;

  const Announcement({
    required this.title,
    required this.description,
    required this.date,
    required this.category,
    this.linkUrl,
  });
}
