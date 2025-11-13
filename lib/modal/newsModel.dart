class NewsItem {
  final String id;
  final String title;
  final String country;
  final String topic;
  final String datetime;
  final String displayTime;
  final String article;

  NewsItem({
    required this.id,
    required this.title,
    required this.country,
    required this.topic,
    required this.datetime,
    required this.displayTime,
    required this.article,
  });

  factory NewsItem.fromJson(Map<String, dynamic> json) {
    return NewsItem(
      id: json['id'],
      title: json['title'],
      country: json['country'],
      topic: json['topic'],
      datetime: json['datetime'],
      displayTime: json['display_time'],
      article: json['article'],
    );
  }
}
