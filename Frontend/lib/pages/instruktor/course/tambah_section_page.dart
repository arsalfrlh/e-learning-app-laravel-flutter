import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:elearning/models/section.dart';
import 'package:elearning/pages/instruktor/course/tambah_lesson_page.dart';
import 'package:elearning/pages/instruktor/main/instruktor_footer_page.dart';
import 'package:elearning/pages/instruktor/main/instruktor_home_page.dart';
import 'package:elearning/services/api_service.dart';
import 'package:flutter/material.dart';

class TambahSectionPage extends StatefulWidget {
  const TambahSectionPage({required this.courseID, super.key});
  final int courseID;

  @override
  State<TambahSectionPage> createState() => _TambahSectionPageState();
}

class _TambahSectionPageState extends State<TambahSectionPage> {
  final ApiService apiService = ApiService();
  List<TextEditingController> sectionController = [];
  final Color themeOrange = const Color(0xFFFF7A00);

  void _addSection(BuildContext context) async {
    if (sectionController.isEmpty) return;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator(color: Colors.orange)),
    );

    final List<Map<String, String>> section =
        sectionController.map((item) => {"title": item.text}).toList();

    final response = await apiService.addSection(widget.courseID, section);
    Navigator.of(context, rootNavigator: true).pop();

    if (response['success'] == true) {
      final List<Section> dataSection =
          (response['data'] as List).map((item) => Section.fromJson(item)).toList();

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
              builder: (context) => TambahLessonPage(section: dataSection),
            ),
          );
        },
        btnOkColor: themeOrange,
      ).show();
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange.shade50,
      appBar: AppBar(
        elevation: 3,
        backgroundColor: themeOrange,
        title: const Text(
          "Tambah Bagian Kursus",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 0.4,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Container(
            padding: const EdgeInsets.all(25),
            constraints: const BoxConstraints(maxWidth: 550),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: themeOrange.withOpacity(0.15),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              children: [
                const Text(
                  "Masukkan Jumlah Bagian Kursus",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Colors.black87,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 15),
                TextFormField(
                  keyboardType: TextInputType.number,
                  onChanged: (value) {
                    if (value.isEmpty) return;
                    final jumlah = int.tryParse(value) ?? 0;
                    setState(() {
                      sectionController =
                          List.generate(jumlah, (_) => TextEditingController());
                    });
                  },
                  decoration: InputDecoration(
                    hintText: "Contoh: 3",
                    prefixIcon: Icon(Icons.numbers, color: themeOrange),
                    filled: true,
                    fillColor: Colors.orange.shade50,
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(color: themeOrange.withOpacity(0.4)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(color: themeOrange, width: 2),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // 🔸 Input untuk setiap section
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: sectionController.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: TextFormField(
                        controller: sectionController[index],
                        decoration: InputDecoration(
                          labelText: "Bagian ${index + 1}",
                          prefixIcon:
                              Icon(Icons.segment_outlined, color: themeOrange),
                          labelStyle: TextStyle(
                            color: themeOrange,
                            fontWeight: FontWeight.w600,
                          ),
                          filled: true,
                          fillColor: Colors.orange.shade50,
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 18),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide:
                                BorderSide(color: themeOrange.withOpacity(0.4)),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide:
                                BorderSide(color: themeOrange, width: 2),
                          ),
                        ),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 30),

                // 🔸 Tombol aksi
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        icon: const Icon(Icons.skip_next),
                        label: const Text("Lewati"),
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const InstruktorFooterPage(),
                            ),
                          );
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.grey.shade700,
                          side: BorderSide(
                              color: Colors.grey.shade400, width: 1.5),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          textStyle: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.add_circle_outline),
                        label: const Text("Tambah Bagian"),
                        onPressed: () => _addSection(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: themeOrange,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          textStyle: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                          shadowColor: Colors.orangeAccent,
                          elevation: 6,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}