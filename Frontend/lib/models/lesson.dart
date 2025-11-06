class Lesson {
  final int id;
  final String title;
  final String contentType;
  final String content;

  Lesson({required this.id, required this.title, required this.contentType, required this.content});
  factory Lesson.fromJson(Map<String, dynamic> json){
    return Lesson(
      id: json['id'],
      title: json['title'],
      contentType: json['content_type'],
      content: json['content']
    );
  }
}
