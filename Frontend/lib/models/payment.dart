import 'package:elearning/models/course.dart';
import 'package:elearning/models/user.dart';

class Payment {
  final int id;
  final String orderID;
  final int total;
  final String paymentType;
  final String paymentChanel;
  final String paymentCode;
  final String status;
  final DateTime expire;
  final User user;
  final Course course;

  Payment(
      {required this.id,
      required this.orderID,
      required this.total,
      required this.paymentType,
      required this.paymentChanel,
      required this.paymentCode,
      required this.status,
      required this.expire,
      required this.user,
      required this.course});

  factory Payment.fromJson(Map<String, dynamic> json) {
    return Payment(
      id: json['id'],
      orderID: json['order_id'],
      total: json['total'],
      paymentType: json['payment_type'],
      paymentChanel: json['payment_chanel'],
      paymentCode: json['payment_code'],
      status: json['status'],
      expire: DateTime.parse(json['expire']),
      user: User.fromJson(json['user']),
      course: Course.fromJson(json['course'])
    );
  }
}
