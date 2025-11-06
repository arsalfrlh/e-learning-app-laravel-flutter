import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:elearning/models/payment.dart';
import 'package:elearning/pages/student/main/payment_page.dart';
import 'package:elearning/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

class GopayPage extends StatelessWidget {
  GopayPage({super.key, required this.payment});
  final Payment payment;
  final ApiService apiService = ApiService();

  void _cekStatus(BuildContext context)async{
    showDialog(
      context: context, 
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator(),));

    final response = await apiService.cekStatus(payment.orderID);
    Navigator.of(context, rootNavigator: true).pop();

    if(response['success'] == true){
      if(response['data']['transaction_status'] == "settlement"){
        AwesomeDialog(
          context: context,
          dialogType: DialogType.success,
          animType: AnimType.bottomSlide,
          dismissOnTouchOutside: false,
          title: response['data']['transaction_status'],
          desc: response['message'],
          btnOkOnPress: (){
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => PaymentPage()));
          }
        ).show();
      }else if(response['data']['transaction_status'] == 'pending'){
        AwesomeDialog(
          context: context,
          dialogType: DialogType.warning,
          animType: AnimType.bottomSlide,
          dismissOnTouchOutside: false,
          title: response['data']['transaction_status'],
          desc: response['message'],
          btnOkOnPress: (){},
          btnOkColor: Colors.orange
        ).show();
      }else if(response['data']['transaction_status'] == 'expire' || response['data']['transaction_status'] == 'cancel'){
        AwesomeDialog(
          context: context,
          dialogType: DialogType.error,
          animType: AnimType.bottomSlide,
          dismissOnTouchOutside: false,
          title: response['data']['transaction_status'],
          desc: response['message'],
          btnOkOnPress: (){
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => PaymentPage()));
          },
          btnOkColor: Colors.red
        ).show();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final orange = const Color(0xFFFF7643);

    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      appBar: AppBar(
        backgroundColor: orange,
        elevation: 0,
        title: const Text(
          "Pembayaran QRIS",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 10,
                    color: Colors.black12.withOpacity(0.1),
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Text(
                    payment.course.title,
                    style: TextStyle(
                      color: orange,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    payment.course.deskripsi,
                    style: const TextStyle(color: Colors.grey),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // QR Code Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 10,
                    color: Colors.black12.withOpacity(0.1),
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Text(
                    "Scan QRIS Berikut Untuk Membayar",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 12),
                  GestureDetector(
                    onTap: () {
                      Clipboard.setData(
                          ClipboardData(text: payment.paymentCode));
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text("Link QRIS disalin ke clipboard")),
                      );
                    },
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: CachedNetworkImage(
                        imageUrl: payment.paymentCode,
                        width: 220,
                        height: 220,
                        fit: BoxFit.cover,
                        errorWidget: (context, url, error) => const Icon(
                            Icons.broken_image,
                            size: 100,
                            color: Colors.grey),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "Order ID: ${payment.orderID}",
                    style:
                        TextStyle(color: orange, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // Payment Details
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 10,
                    color: Colors.black12.withOpacity(0.1),
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Detail Pembayaran",
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 10),
                  infoRow("Nama Pengguna", payment.user.name),
                  infoRow("Email", payment.user.email),
                  infoRow("Tipe Pembayaran", payment.paymentType.toUpperCase()),
                  infoRow("Channel", payment.paymentChanel),
                  infoRow("Total",
                      "Rp ${NumberFormat('#,###').format(payment.total)}"),
                  infoRow("Status", payment.status.toUpperCase(),
                      valueColor: orange),
                  infoRow("Kadaluarsa",
                      DateFormat('dd MMM yyyy HH:mm').format(payment.expire)),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // Button
            ElevatedButton.icon(
              icon: const Icon(Icons.refresh_rounded, color: Colors.white),
              label: Text(
                payment.status == "pending" ? "Cek Status Pembayaran" : payment.status.toUpperCase(),
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: orange,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 5,
              ),
              onPressed: payment.status == 'pending' ? () => _cekStatus(context) : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget infoRow(String label, String value, {Color? valueColor}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.black54)),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: valueColor ?? Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
