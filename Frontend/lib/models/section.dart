import 'package:elearning/models/lesson.dart';

class Section {
  final int id;
  final String title;
  final int? lessonCount;
  List<Lesson> lesson;

  Section({required this.id, required this.title, this.lessonCount, required this.lesson});
  factory Section.fromJson(Map<String, dynamic> json) {
    return Section(
      id: json['id'],
      title: json['title'],
      lessonCount: json['course_lesson_count'],
      lesson: json['course_lesson'] != null ? (json['course_lesson'] as List).map((item) => Lesson.fromJson(item)).toList() : []
    );
  }
}
