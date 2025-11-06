import 'dart:io';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:elearning/models/course.dart';
import 'package:elearning/models/user.dart';
import 'package:elearning/pages/instruktor/course/tambah_section_page.dart';
import 'package:elearning/pages/instruktor/main/instruktor_footer_page.dart';
import 'package:elearning/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class TambahCoursePage extends StatefulWidget {
  const TambahCoursePage({super.key});

  @override
  State<TambahCoursePage> createState() => _TambahCoursePageState();
}

class _TambahCoursePageState extends State<TambahCoursePage> {
  final ApiService apiService = ApiService();
  final titleController = TextEditingController();
  final deskripsiController = TextEditingController();
  final priceController = TextEditingController();
  XFile? thumbnail;

  void _tambah(BuildContext context) async {
    if (titleController.text.isNotEmpty &&
        deskripsiController.text.isNotEmpty &&
        priceController.text.isNotEmpty &&
        thumbnail != null) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) =>
            const Center(child: CircularProgressIndicator(color: Colors.orange)),
      );

      final newCourse = Course(
        id: 0,
        title: titleController.text,
        deskripsi: deskripsiController.text,
        price: int.parse(priceController.text),
        transaksiCount: 0,
        sectionCount: 0,
        status: "",
        user: User(id: 0, name: "", email: "", role: ""),
        section: [],
        enrollment: []
      );

      final response = await apiService.addCourse(newCourse, thumbnail!);
      Navigator.of(context, rootNavigator: true).pop();

      if (response['success'] == true) {
        AwesomeDialog(
          context: context,
          dialogType: DialogType.success,
          animType: AnimType.bottomSlide,
          dismissOnTouchOutside: false,
          title: "Sukses",
          desc: response['message'],
          btnOkOnPress: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    TambahSectionPage(courseID: response['data']['id']),
              ),
            );
          },
        ).show();
      } else {
        AwesomeDialog(
          context: context,
          dialogType: DialogType.error,
          animType: AnimType.bottomSlide,
          dismissOnTouchOutside: false,
          title: "Error",
          desc: response['message'].toString(),
          btnOkColor: Colors.red,
          btnOkOnPress: () {},
        ).show();
      }
    }
  }

  void pilih() async {
    thumbnail = await ImagePicker().pickImage(source: ImageSource.gallery);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final themeOrange = const Color(0xFFFF7A00);

    return Scaffold(
      backgroundColor: Colors.orange.shade50,
      appBar: AppBar(
        elevation: 3,
        backgroundColor: themeOrange,
        centerTitle: true,
        title: const Text(
          "Tambah Kursus Baru",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
          ),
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
                )
              ],
            ),
            child: Column(
              children: [
                // 🔸 Header Text
                const Text(
                  "Form Tambah Kursus",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                    letterSpacing: 0.4,
                  ),
                ),
                const SizedBox(height: 25),

                // 🔸 Gambar
                GestureDetector(
                  onTap: pilih,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    height: 160,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.orange.shade50,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: themeOrange, width: 2),
                    ),
                    child: thumbnail == null
                        ? Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.add_photo_alternate_outlined,
                                  color: themeOrange, size: 50),
                              const SizedBox(height: 10),
                              Text(
                                "Pilih Gambar Kursus",
                                style: TextStyle(
                                  color: themeOrange,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          )
                        : ClipRRect(
                            borderRadius: BorderRadius.circular(18),
                            child: Image.file(
                              File(thumbnail!.path),
                              fit: BoxFit.cover,
                              width: double.infinity,
                            ),
                          ),
                  ),
                ),

                const SizedBox(height: 20),

                // 🔸 Input Fields
                _buildInputField(
                  label: "Nama Kursus",
                  icon: Icons.menu_book_outlined,
                  controller: titleController,
                ),
                _buildInputField(
                  label: "Deskripsi Kursus",
                  icon: Icons.description_outlined,
                  controller: deskripsiController,
                  maxLines: 3,
                ),
                _buildInputField(
                  label: "Harga Kursus",
                  icon: Icons.attach_money_rounded,
                  controller: priceController,
                  keyboardType: TextInputType.number,
                ),

                const SizedBox(height: 30),

                // 🔸 Tombol Aksi
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        icon: const Icon(Icons.close),
                        label: const Text("Batal"),
                        onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => InstruktorFooterPage())),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: themeOrange,
                          side: BorderSide(color: themeOrange, width: 2),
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
                        icon: const Icon(Icons.save),
                        label: const Text("Simpan Kursus"),
                        onPressed: () => _tambah(context),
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

  Widget _buildInputField({
    required String label,
    required IconData icon,
    required TextEditingController controller,
    TextInputType? keyboardType,
    int maxLines = 1,
  }) {
    final themeOrange = const Color(0xFFFF7A00);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: themeOrange),
          filled: true,
          fillColor: Colors.orange.shade50,
          labelStyle: TextStyle(
            color: themeOrange,
            fontWeight: FontWeight.w600,
          ),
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
    );
  }
}