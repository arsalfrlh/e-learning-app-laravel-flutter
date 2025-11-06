import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:elearning/models/payment.dart';
import 'package:elearning/pages/student/payment/bank_page.dart';
import 'package:elearning/pages/student/payment/gopay_page.dart';
import 'package:elearning/services/api_service.dart';
import 'package:flutter/material.dart';

class AdminPaymentPage extends StatefulWidget {
  const AdminPaymentPage({super.key});

  @override
  State<AdminPaymentPage> createState() => _AdminPaymentPageState();
}

class _AdminPaymentPageState extends State<AdminPaymentPage> {
  final ApiService apiService = ApiService();
  List<Payment> paymentList = [];
  List<Payment> filteredPayments = [];
  bool isLoading = false;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    fetchPayment();
  }

  Future<void> fetchPayment() async {
    setState(() => isLoading = true);
    paymentList = await apiService.allPaymentAdmin();
    filteredPayments = paymentList;
    setState(() => isLoading = false);
  }

  void _searchPayment(String query) {
    final result = paymentList.where((p) {
      final title = p.course.title.toLowerCase();
      final status = p.status.toLowerCase();
      return title.contains(query.toLowerCase()) ||
          status.contains(query.toLowerCase());
    }).toList();
    setState(() => filteredPayments = result);
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'settlement':
        return Colors.green;
      case 'pending':
        return Colors.orange;
      default:
        return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange.shade50,
      appBar: AppBar(
        title: const Text(
          "Transaksi Kursus",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.orange,
        elevation: 0,
      ),
      body: RefreshIndicator(
        onRefresh: fetchPayment,
        child: isLoading
            ? const Center(
                child: CircularProgressIndicator(color: Colors.orange))
            : Column(
                children: [
                  // 🔶 Header Card
                  Container(
                    margin: const EdgeInsets.all(16),
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.orange,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.orange.withOpacity(0.4),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      children: const [
                        Icon(Icons.receipt_long, color: Colors.white, size: 32),
                        SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            "Riwayat Pembayaran Siswa",
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // 🔍 Search Bar
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: TextField(
                      controller: _searchController,
                      onChanged: _searchPayment,
                      decoration: InputDecoration(
                        hintText: "Cari berdasarkan judul atau status...",
                        prefixIcon:
                            const Icon(Icons.search, color: Colors.orange),
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 14),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),

                  // 📋 Daftar Pembayaran
                  Expanded(
                    child: filteredPayments.isEmpty
                        ? const Center(
                            child: Text(
                              "Tidak ada transaksi ditemukan.",
                              style:
                                  TextStyle(fontSize: 16, color: Colors.grey),
                            ),
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            itemCount: filteredPayments.length,
                            itemBuilder: (context, index) {
                              final payment = filteredPayments[index];
                              final course = payment.course;

                              return AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                                margin: const EdgeInsets.only(bottom: 14),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(18),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.2),
                                      blurRadius: 6,
                                      offset: const Offset(0, 3),
                                    ),
                                  ],
                                ),
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(18),
                                  onTap: () {
                                    // if (payment.paymentType ==
                                    //     "bank_transfer") {
                                    //   Navigator.push(
                                    //     context,
                                    //     MaterialPageRoute(
                                    //       builder: (context) =>
                                    //           BankPage(payment: payment),
                                    //     ),
                                    //   ).then((_) => fetchPayment());
                                    // } else if (payment.paymentType == "gopay") {
                                    //   Navigator.push(
                                    //     context,
                                    //     MaterialPageRoute(
                                    //       builder: (context) =>
                                    //           GopayPage(payment: payment),
                                    //     ),
                                    //   ).then((_) => fetchPayment());
                                    // } else {
                                    //   AwesomeDialog(
                                    //     context: context,
                                    //     dialogType: DialogType.error,
                                    //     animType: AnimType.bottomSlide,
                                    //     title: "Tidak Dikenal",
                                    //     desc:
                                    //         "Metode pembayaran tidak ditemukan",
                                    //     btnOkOnPress: () {},
                                    //     btnOkColor: Colors.red,
                                    //   ).show();
                                    // }
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.all(12),
                                    child: Row(
                                      children: [
                                        ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(14),
                                          child: CachedNetworkImage(
                                            imageUrl:
                                                "http://10.0.2.2:8000/images/${course.thumbnail}",
                                            width: 90,
                                            height: 90,
                                            fit: BoxFit.cover,
                                            errorWidget: (context, url,
                                                    error) =>
                                                const Icon(Icons.broken_image,
                                                    color: Colors.grey,
                                                    size: 70),
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                course.title,
                                                style: const TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.black87,
                                                ),
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                              const SizedBox(height: 6),
                                              Text(
                                                "Pengajar: ${course.user.name}",
                                                style: const TextStyle(
                                                  fontSize: 13,
                                                  color: Colors.grey,
                                                ),
                                              ),
                                              const SizedBox(height: 6),
                                              Text(
                                                "Siswa: ${payment.user.name}",
                                                style: const TextStyle(
                                                  fontSize: 13,
                                                  color: Colors.grey,
                                                ),
                                              ),
                                              const SizedBox(height: 6),
                                              Text(
                                                "Total: Rp${payment.total}",
                                                style: const TextStyle(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w600,
                                                  color: Colors.orange,
                                                ),
                                              ),
                                              const SizedBox(height: 6),
                                              Row(
                                                children: [
                                                  Icon(
                                                    Icons.circle,
                                                    size: 10,
                                                    color: _getStatusColor(
                                                        payment.status),
                                                  ),
                                                  const SizedBox(width: 6),
                                                  Text(
                                                    payment.status
                                                        .toUpperCase(),
                                                    style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: _getStatusColor(
                                                          payment.status),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
      ),
    );
  }
}
