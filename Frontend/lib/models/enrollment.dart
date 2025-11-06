import 'package:elearning/models/course.dart';
import 'package:elearning/models/user.dart';

class Enrollment {
  final int id;
  final String status;
  final User user;
  final Course course;

  Enrollment({required this.id, required this.status, required this.user, required this.course});
  factory Enrollment.fromJson(Map<String, dynamic> json){
    return Enrollment(
      id: json['id'],
      status: json['status'],
      user: User.fromJson(json['user']),
      course: Course.fromJson(json['course'])
    );
  }
}
