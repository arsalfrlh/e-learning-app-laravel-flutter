import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:elearning/models/course.dart';
import 'package:elearning/models/payment.dart';
import 'package:elearning/models/user.dart';
import 'package:elearning/pages/main/message_page.dart';
import 'package:elearning/pages/student/payment/bank_page.dart';
import 'package:elearning/pages/student/payment/gopay_page.dart';
import 'package:elearning/pages/student/payment/store_page.dart';
import 'package:elearning/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OrderCoursePage extends StatefulWidget {
  const OrderCoursePage({required this.course, this.student});
  final Course course;
  final User? student;

  @override
  State<OrderCoursePage> createState() => _OrderCoursePageState();
}

class _OrderCoursePageState extends State<OrderCoursePage> {
  final ApiService apiService = ApiService();
  final paymentTypeController = TextEditingController();
  final bankController = TextEditingController();
  final storeController = TextEditingController();

  void _payment(BuildContext context) async {
    if (paymentTypeController.text.isNotEmpty) {
      showDialog(
        context: context,
        builder: (context) => const Center(child: CircularProgressIndicator()),
      );

      final response = await apiService.studentOrderCourse(
        widget.course.id,
        paymentTypeController.text,
        bankController.text,
        storeController.text,
      );

      Navigator.of(context, rootNavigator: true).pop();

      if (response['success'] == true) {
        final Payment dataPayment = Payment.fromJson(response['data']);
        if (response['data']['payment_type'] == 'bank_transfer') {
          AwesomeDialog(
            context: context,
            dialogType: DialogType.success,
            animType: AnimType.bottomSlide,
            title: "Sukses",
            desc: response['message'],
            btnOkOnPress: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => BankPage(payment: dataPayment)));
            },
          ).show();
        } else if (response['data']['payment_type'] == "gopay") {
          AwesomeDialog(
            context: context,
            dialogType: DialogType.success,
            animType: AnimType.bottomSlide,
            title: "Sukses",
            desc: response['message'],
            btnOkOnPress: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => GopayPage(payment: dataPayment)));
            },
          ).show();
        } else if(response['data']['payment_type'] == "cstore"){
          AwesomeDialog(
            context: context,
            dialogType: DialogType.success,
            animType: AnimType.bottomSlide,
            title: "Sukses",
            desc: response['message'],
            btnOkOnPress: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => StorePage(payment: dataPayment)));
            },
          ).show();
        }
         else {
          AwesomeDialog(
                  context: context,
                  dialogType: DialogType.error,
                  animType: AnimType.bottomSlide,
                  title: "Error",
                  desc: response['message'],
                  btnOkOnPress: () {},
                  btnOkColor: Colors.red)
              .show();
        }
      } else {
        AwesomeDialog(
          context: context,
          dialogType: DialogType.error,
          animType: AnimType.bottomSlide,
          title: "Error",
          desc: response['message'].toString(),
          btnOkOnPress: () {},
          btnOkColor: Colors.red,
        ).show();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final course = widget.course;
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8F2),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 4,
        shadowColor: Colors.orange.withOpacity(0.2),
        centerTitle: true,
        title: const Text(
          "Detail Kursus",
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w700,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.orange),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Gambar Kursus
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: CachedNetworkImage(
              imageUrl: "http://10.0.2.2:8000/images/${course.thumbnail}",
              height: 220,
              width: double.infinity,
              fit: BoxFit.cover,
              placeholder: (context, url) =>
                  const Center(child: CircularProgressIndicator()),
              errorWidget: (context, url, error) =>
                  const Icon(Icons.broken_image, size: 120),
            ),
          ),
          const SizedBox(height: 16),

          // Informasi Kursus
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                    color: Colors.orange.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4))
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  course.title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF333333),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  course.deskripsi,
                  style: const TextStyle(
                    fontSize: 15,
                    color: Color(0xFF777777),
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(Icons.attach_money, color: Colors.green),
                    Text(
                      "Rp ${course.price}",
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 18,
                        color: Colors.green,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Icon(Icons.star, color: Colors.orange, size: 20),
                    const Text("4.7",
                        style: TextStyle(fontWeight: FontWeight.w600)),
                    const SizedBox(width: 12),
                    Text(
                      "${course.transaksiCount} terjual",
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.orange,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Info Instruktur
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.orange.withOpacity(0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                )
              ],
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 35,
                  backgroundColor: Colors.orange.shade100,
                  backgroundImage: course.user.profile != null
                      ? NetworkImage(
                          "http://10.0.2.2:8000/images/${course.user.profile}")
                      : null,
                  child: course.user.profile == null
                      ? const Icon(Icons.person, color: Colors.orange, size: 40)
                      : null,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        course.user.name,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        course.user.email,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Colors.grey,
                        ),
                      ),
                      if (course.user.bio != null)
                        Text(
                          course.user.bio!,
                          style: const TextStyle(
                            fontSize: 13,
                            color: Colors.black54,
                          ),
                        ),
                    ],
                  ),
                ),
                IconButton(onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context) => MessagePage(receiver: course.user, sender: widget.student!)));
                }, icon: Icon(Icons.message_rounded, color: Colors.orange,))
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Form Pembayaran
          _buildPaymentForm(),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF7643),
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              elevation: 4,
              shadowColor: Colors.orangeAccent,
            ),
            onPressed: () => _payment(context),
            child: const Text(
              "Order Kursus Sekarang",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPaymentForm() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.orange.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 4))
        ],
      ),
      child: Column(
        children: [
          _buildDropdown(
            "Metode Pembayaran",
            paymentTypeController,
            {
              "bank_transfer": "Transfer Bank",
              "cstore": "Convenience Store",
              "gopay": "QRIS / GoPay",
            },
          ),
          if (paymentTypeController.text == "bank_transfer")
            _buildDropdown(
              "Pilih Bank",
              bankController,
              {
                "bca": "Bank Central Asia",
                "bri": "Bank Rakyat Indonesia",
                "bni": "Bank Negara Indonesia",
                "cimb": "CIMB Niaga",
              },
            ),
          if (paymentTypeController.text == "cstore")
            _buildDropdown(
              "Pilih Store",
              storeController,
              {
                "alfamart": "Alfamart",
                "indomaret": "Indomaret",
              },
            ),
        ],
      ),
    );
  }

  Widget _buildDropdown(String label, TextEditingController controller,
      Map<String, String> options) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: DropdownButtonFormField<String>(
        value: controller.text.isNotEmpty ? controller.text : null,
        items: options.entries
            .map(
              (entry) => DropdownMenuItem<String>(
                value: entry.key,
                child: Text(entry.value),
              ),
            )
            .toList(),
        onChanged: (value) {
          setState(() => controller.text = value!);
        },
        decoration: InputDecoration(
          labelText: label,
          floatingLabelStyle: const TextStyle(color: Color(0xFFFF7643)),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Color(0xFFFF7643), width: 2),
            borderRadius: BorderRadius.circular(12),
          ),
          border: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.grey),
            borderRadius: BorderRadius.circular(12),
          ),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
    );
  }
}
