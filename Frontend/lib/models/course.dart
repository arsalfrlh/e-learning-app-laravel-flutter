import 'package:elearning/models/enrollment.dart';
import 'package:elearning/models/section.dart';
import 'package:elearning/models/user.dart';

class Course {
  final int id;
  final String title;
  final String deskripsi;
  final String? thumbnail;
  final int price;
  final String status;
  final int transaksiCount;
  final int sectionCount;
  final List<Section> section;
  final User user;
  final List<Enrollment> enrollment;

  Course({required this.id, required this.title, required this.deskripsi, this.thumbnail, required this.price, required this.status, required this.transaksiCount, required this.sectionCount, required this.section, required this.user, required this.enrollment});
  factory Course.fromJson(Map<String, dynamic> json){
    return Course(
      id: json['id'],
      title: json['title'],
      deskripsi: json['description'],
      thumbnail: json['thumbnail'],
      price: json['price'],
      status: json['status'],
      transaksiCount: json['transaksi_count'],
      sectionCount: json['course_section_count'],
      section: json['course_section'] != null ? (json['course_section'] as List).map((item) => Section.fromJson(item)).toList() : [],
      user: User.fromJson(json['user']),
      enrollment: json['enrollment'] != null ? (json['enrollment'] as List).map((item) => Enrollment.fromJson(item)).toList() : []
    );
  }
}
