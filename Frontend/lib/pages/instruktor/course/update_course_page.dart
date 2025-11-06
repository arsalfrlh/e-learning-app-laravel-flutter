import 'dart:io';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:elearning/models/course.dart';
import 'package:elearning/models/section.dart';
import 'package:elearning/models/user.dart';
import 'package:elearning/pages/instruktor/course/tambah_section_page.dart';
import 'package:elearning/pages/instruktor/course/update_section_lesson_page.dart';
import 'package:elearning/pages/instruktor/main/instruktor_footer_page.dart';
import 'package:elearning/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class UpdateCoursePage extends StatefulWidget {
  const UpdateCoursePage({required this.course});
  final Course course;

  @override
  State<UpdateCoursePage> createState() => _UpdateCoursePageState();
}

class _UpdateCoursePageState extends State<UpdateCoursePage> {
  final ApiService apiService = ApiService();
  late TextEditingController titleController;
  late TextEditingController deskripsiController;
  late TextEditingController priceController;
  XFile? thumbnail;

  void _update(BuildContext context) async {
    if (titleController.text.isNotEmpty &&
        deskripsiController.text.isNotEmpty &&
        priceController.text.isNotEmpty) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(
            child: CircularProgressIndicator(color: Colors.orange)),
      );

      final updateCourse = Course(
        id: widget.course.id,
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

      final response = await apiService.updateCourse(updateCourse, thumbnail);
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
            Navigator.pop(context);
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
  void initState() {
    super.initState();
    titleController = TextEditingController(text: widget.course.title);
    deskripsiController = TextEditingController(text: widget.course.deskripsi);
    priceController =
        TextEditingController(text: widget.course.price.toString());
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
          "Update Kursus",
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
            constraints: const BoxConstraints(maxWidth: 600),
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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Form Update Kursus",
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
                    height: 200,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.orange.shade50,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: themeOrange, width: 2),
                    ),
                    child: thumbnail == null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(18),
                            child: CachedNetworkImage(
                              imageUrl:
                                  "http://10.0.2.2:8000/images/${widget.course.thumbnail}",
                              fit: BoxFit.cover,
                              width: double.infinity,
                              errorWidget: (context, url, error) => Icon(
                                Icons.broken_image,
                                size: 80,
                                color: themeOrange,
                              ),
                            ),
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

                // 🔸 List Section
                const SizedBox(height: 10),
                const Text(
                  "Daftar Section",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 10),
                IconButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (context) => TambahSectionPage(
                                  courseID: widget.course.id)));
                    },
                    icon: Icon(
                      Icons.add,
                      size: 30,
                    )),
                const SizedBox(height: 10),
                UpdateSectionList(
                  sectionList: widget.course.section,
                ),

                const SizedBox(height: 30),

                // 🔸 Tombol Aksi
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        icon: const Icon(Icons.close),
                        label: const Text("Batal"),
                        onPressed: () => Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => InstruktorFooterPage(),
                          ),
                        ),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: themeOrange,
                          side: BorderSide(color: themeOrange, width: 2),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.save),
                        label: const Text("Update Kursus"),
                        onPressed: () => _update(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: themeOrange,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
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

class UpdateSectionList extends StatelessWidget {
  const UpdateSectionList({required this.sectionList});
  final List<Section> sectionList;

  void deleteSection(BuildContext context, int sectionID) {
    AwesomeDialog(
            context: context,
            dialogType: DialogType.warning,
            title: "Hapus Bagian Kursus",
            desc: "Apakah Anda Yakin akan menghapus Bagian Kuliah ini?",
            btnOkOnPress: () async {
              final response =
                  await ApiService().deleteSectionLesson(sectionID);
              if (response['success'] == true) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(response['message']),
                    backgroundColor: Colors.red.shade400,
                    duration: const Duration(seconds: 2),
                  ),
                );
                Navigator.pop(context);
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(response['message']),
                    backgroundColor: Colors.red.shade400,
                    duration: const Duration(seconds: 2),
                  ),
                );
              }
            },
            btnOkColor: Colors.orange,
            btnCancelOnPress: () {},
            btnCancelColor: Colors.green)
        .show();
  }

  @override
  Widget build(BuildContext context) {
    final themeOrange = const Color(0xFFFF7A00);

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: sectionList.length,
      separatorBuilder: (context, index) => Divider(
        color: themeOrange.withOpacity(0.3),
        thickness: 1,
        height: 20,
        indent: 55,
        endIndent: 10,
      ),
      itemBuilder: (context, index) {
        final section = sectionList[index];

        return InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => InstruktorFooterPage(),
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
            child: Row(
              children: [
                // 🔸 Ganti bulatan dengan ikon
                Icon(
                  Icons.menu_book_rounded,
                  color: themeOrange,
                  size: 28,
                ),
                const SizedBox(width: 12),

                // 🔸 Judul Section
                Expanded(
                  child: Text(
                    section.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),

                // 🔸 Tombol Edit
                IconButton(
                  icon: Icon(Icons.edit_note_rounded,
                      color: themeOrange, size: 28),
                  tooltip: "Edit Section",
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => UpdateSectionLessonPage(
                          sectionList: sectionList,
                          section: section,
                        ),
                      ),
                    );
                  },
                ),

                // 🔸 Tombol Hapus
                IconButton(
                  icon: Icon(Icons.delete_outline_rounded,
                      color: Colors.red.shade400),
                  tooltip: "Hapus Section",
                  onPressed: () => deleteSection(context, section.id),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
