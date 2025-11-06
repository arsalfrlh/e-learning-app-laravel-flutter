import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:elearning/pages/student/main/footer_page.dart';
import 'package:elearning/pages/student/main/payment_page.dart';
import 'package:elearning/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:elearning/models/payment.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

class BankPage extends StatefulWidget {
  const BankPage({super.key, required this.payment});
  final Payment payment;

  @override
  State<BankPage> createState() => _BankPageState();
}

class _BankPageState extends State<BankPage> {
  final ApiService apiService = ApiService();

  void _cekStatus(BuildContext context)async{
    showDialog(
      context: context, 
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator(),));

    final response = await apiService.cekStatus(widget.payment.orderID);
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
    final payment = widget.payment;
    final formattedDate =
        DateFormat('dd MMM yyyy • HH:mm').format(payment.expire);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF7643),
        title: const Text(
          "Pembayaran Bank",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // HEADER BANK LOGO
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFFFE9D6),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  if(widget.payment.paymentChanel == "bca")
                  CachedNetworkImage(imageUrl: "https://madingloker.com/wp-content/uploads/2022/02/Bank-BCA-03-scaled.jpg", height: 60, fit: BoxFit.cover, errorWidget: (context, url, error) => Icon(Icons.broken_image, size: 60,),),
                  if(widget.payment.paymentChanel == "bri")
                  CachedNetworkImage(imageUrl: "https://i.pinimg.com/564x/26/e2/b9/26e2b9b04625dbc84ab2430347c8d071.jpg", height: 60, fit: BoxFit.cover, errorWidget: (context, url, error) => Icon(Icons.broken_image, size: 60,),),
                  if(widget.payment.paymentChanel == "bni")
                  CachedNetworkImage(imageUrl: "https://2.bp.blogspot.com/-2b8O-GNBjO0/UlyZn4f0lpI/AAAAAAAAC1o/ZWoScPp5Mrs/w1200-h630-p-k-no-nu/Logo-Bank-BNI-dark_BG.png", height: 60, fit: BoxFit.cover, errorWidget: (context, url, error) => Icon(Icons.broken_image, size: 60,),),
                  if(widget.payment.paymentChanel == "cimb")
                  CachedNetworkImage(imageUrl: "http://advancetechpower.com.my/wp-content/uploads/2016/05/cimb-bank-logo-vector.jpg", height: 60, fit: BoxFit.cover, errorWidget: (context, url, error) => Icon(Icons.broken_image, size: 60,),),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if(widget.payment.paymentChanel == "bca")
                        Text(
                          "Bank Central Asia",
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFFF7643),
                          ),
                        ),
                        if(widget.payment.paymentChanel == "bri")
                        Text(
                          "Bank Rakyat Indonesia",
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFFF7643),
                          ),
                        ),
                        if(widget.payment.paymentChanel == "bni")
                        Text(
                          "Bank Negara Indonesia",
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFFF7643),
                          ),
                        ),
                        if(widget.payment.paymentChanel == "cimb")
                        Text(
                          "Bank Cimb Niaga",
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFFF7643),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "Transfer Bank",
                          style: const TextStyle(
                            color: Colors.black54,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),

            const SizedBox(height: 30),

            // DETAIL KURSUS DAN USER
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Detail Pembelian",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const Divider(height: 20),
                    _infoRow("Nama Kursus", payment.course.title),
                    _infoRow("Nama Pembeli", payment.user.name),
                    _infoRow("Order ID", payment.orderID),
                    _infoRow("Status", payment.status.toUpperCase(),
                        color: payment.status == "pending"
                            ? Colors.orange
                            : Colors.green),
                    _infoRow("Kadaluarsa", formattedDate),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // KODE PEMBAYARAN
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFFF7643),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  const Text(
                    "Kode Pembayaran",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 8),
                  SelectableText(
                    payment.paymentCode,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      letterSpacing: 1.2,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton.icon(
                    onPressed: () {
                      Clipboard.setData(ClipboardData(text: widget.payment.paymentCode));
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Kode pembayaran disalin!"),
                          backgroundColor: Colors.orange,
                        ),
                      );
                    },
                    icon: const Icon(Icons.copy, color: Colors.white),
                    label: const Text("Salin Kode"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white24,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // TOTAL PEMBAYARAN
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFF5F5F5),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFFF7643), width: 1),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Total Pembayaran",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                  Text(
                    "Rp ${payment.total}",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFFF7643),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // TOMBOL KONFIRMASI
            ElevatedButton(
              onPressed: widget.payment.status == "pending" ? () => _cekStatus(context) : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFF7643),
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
              ),
              child: Text(
                widget.payment.status == "pending" ? "Cek Status Pembayaran" : widget.payment.status.toUpperCase(),
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(String title, String value, {Color color = Colors.black87}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: const TextStyle(
                  color: Colors.black54, fontWeight: FontWeight.w500)),
          const SizedBox(width: 10),
          Flexible(
            child: Text(
              value,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }
}
