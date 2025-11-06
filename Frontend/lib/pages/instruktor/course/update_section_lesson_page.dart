import 'dart:io';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:elearning/models/section.dart';
import 'package:elearning/pages/instruktor/course/tambah_lesson_page.dart';
import 'package:elearning/pages/instruktor/main/instruktor_footer_page.dart';
import 'package:elearning/services/api_service.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

class UpdateSectionLessonPage extends StatefulWidget {
  const UpdateSectionLessonPage({required this.sectionList, required this.section});
  final List<Section> sectionList;
  final Section section;

  @override
  State<UpdateSectionLessonPage> createState() => _UpdateSectionLessonPageState();
}

class _UpdateSectionLessonPageState extends State<UpdateSectionLessonPage> {
  final ApiService apiService = ApiService();
  late TextEditingController titleSectionController;
  late List<TextEditingController> titleController;
  late List<TextEditingController> typeController;
  late List<TextEditingController> sectionIDController;
  List<File> content = [];
  List<Map<String, String>> oldContent = [];
  String? selectedSectionId;

  final Color orange = const Color(0xFFFF9800);

  @override
  void initState() {
    super.initState();
    titleSectionController = TextEditingController(text: widget.section.title);
    titleController = List.generate(widget.section.lesson.length, (index) => TextEditingController(text: widget.section.lesson[index].title));
    typeController = List.generate(widget.section.lesson.length, (index) => TextEditingController(text: widget.section.lesson[index].contentType));
    sectionIDController = List.generate(widget.section.lesson.length, (index) => TextEditingController(text: widget.section.id.toString()));
    selectedSectionId = widget.section.id.toString();
  }

  void _update(BuildContext context)async{
    if(titleSectionController.text.isNotEmpty && titleController.length == widget.section.lesson.length 
    && typeController.length == widget.section.lesson.length && sectionIDController.length == widget.section.lesson.length
    && oldContent.length == content.length){
      showDialog(
        context: context, 
        barrierDismissible: false,
        builder: (context) => const Center(child: CircularProgressIndicator(),));

      final updateSection = Section(
        id: widget.section.id,
        title: titleSectionController.text,
        lesson: []
      );
      List<Map<String, dynamic>> lesson = [];
      for(int i = 0; i < widget.section.lesson.length; i++){
        lesson.add({
          "id_lesson": widget.section.lesson[i].id,
          "id_section": sectionIDController[i].text.toString(),
          "title": titleController[i].text,
          "type": typeController[i].text
        });
      }

      final response = await apiService.sectionLessonUpdate(updateSection, lesson, oldContent, content);
      if(response['success'] == true){
        AwesomeDialog(
          context: context,
          dialogType: DialogType.success,
          animType: AnimType.bottomSlide,
          dismissOnTouchOutside: false,
          title: "Sukses",
          desc: response['message'],
          btnOkOnPress: (){
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => InstruktorFooterPage()));
          },
        ).show();
      }else{
        AwesomeDialog(
          context: context,
          dialogType: DialogType.error,
          animType: AnimType.bottomSlide,
          dismissOnTouchOutside: false,
          title: "Error",
          desc: response['message'].toString(),
          btnOkOnPress: (){},
          btnOkColor: Colors.red
        ).show();
      }
    }
  }

  void pilih(String oldFile, int index) async {
    FilePickerResult? pickedContent = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['mp4', 'mov', 'avi', 'mkv', 'pdf', 'doc', 'docx', 'ppt', 'pptx'],
    );

    if (pickedContent != null && pickedContent.files.single.path != null) {
      setState(() {
        final file = File(pickedContent.files.single.path!);

        if (index < content.length) {
          content[index] = file;
          oldContent[index]['nama_content'] = oldFile;
        } else {
          content.add(file);
          oldContent.add({
            "nama_content": oldFile
          });
        }
      });
    } else {
      // Opsional: tampilkan notifikasi kalau user batal memilih file
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Tidak ada file yang dipilih"),
          backgroundColor: Colors.orange,
        ),
      );
    }
  }

  final Map<String, String> typeOptions = {
    "video": "Video",
    "document": "PDF/DOCX/EXCEL/PPT"
  };

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> sectionOptions = {
      for (var dataSection in widget.sectionList)
        dataSection.id.toString(): dataSection.title
    };

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: orange,
        title: const Text(
          "Update Pelajaran",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        elevation: 4,
        centerTitle: true,
        actions: [
          IconButton(onPressed: (){
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => TambahLessonPage(section: widget.sectionList)));
          }, icon: Icon(Icons.add))
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: TextFormField(
                  controller: titleSectionController,
                  decoration: InputDecoration(
                    labelText: "Bagian",
                    labelStyle: TextStyle(color: orange),
                    prefixIcon: Icon(Icons.format_list_numbered, color: orange),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: widget.section.lesson.length,
              itemBuilder: (context, index) {
                return Card(
                  elevation: 4,
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        GestureDetector(
                          onTap: () => pilih(widget.section.lesson[index].content, index),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Container(
                              width: 120,
                              height: 120,
                              color: orange.withOpacity(0.1),
                              child: Icon(Icons.upload_file, size: 50, color: orange),
                              // child: content[index].path.isNotEmpty
                              //     ? _buildFilePreview(content[index])
                              //     : Icon(Icons.upload_file, size: 50, color: orange),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        DropdownButtonFormField<String>(
                          value: selectedSectionId,
                          items: sectionOptions.entries.map((entry) {
                            return DropdownMenuItem<String>(
                              value: entry.key,
                              child: Text(entry.value),
                            );
                          }).toList(),
                          onChanged: (newValue) {
                            setState(() {
                              sectionIDController[index].text = newValue!;
                            });
                          },
                          decoration: InputDecoration(
                            labelText: "Pilih Bagian Kursus",
                            labelStyle: TextStyle(color: orange),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: titleController[index],
                          decoration: InputDecoration(
                            labelText: "Judul Pelajaran ${index + 1}",
                            labelStyle: TextStyle(color: orange),
                            prefixIcon:
                                Icon(Icons.bookmark_added, color: orange),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        DropdownButtonFormField<String>(
                          value: typeController[index].text.isNotEmpty
                              ? typeController[index].text
                              : null,
                          items: typeOptions.entries.map((entry) {
                            return DropdownMenuItem<String>(
                              value: entry.key,
                              child: Text(entry.value),
                            );
                          }).toList(),
                          onChanged: (newValue) {
                            setState(() {
                              typeController[index].text = newValue!;
                            });
                          },
                          decoration: InputDecoration(
                            labelText: "Tipe Pelajaran",
                            labelStyle: TextStyle(color: orange),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                OutlinedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const InstruktorFooterPage()));
                  },
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: orange, width: 2),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30)),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 30, vertical: 14),
                  ),
                  child: Text("Lewati",
                      style: TextStyle(
                          color: orange, fontWeight: FontWeight.bold)),
                ),
                ElevatedButton(
                  onPressed: () => _update(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: orange,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 30, vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30)),
                  ),
                  child: const Text("Update Pelajaran",
                      style: TextStyle(
                          color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

Widget _buildFilePreview(File file) {
  final ext = file.path.split('.').last.toLowerCase();

  if (['jpg', 'jpeg', 'png', 'gif'].contains(ext)) {
    return Image.file(file, fit: BoxFit.cover);
  } else if (['mp4', 'mov', 'avi', 'mkv'].contains(ext)) {
    return const Icon(Icons.video_file, color: Colors.orange, size: 50);
  } else if (['pdf'].contains(ext)) {
    return const Icon(Icons.picture_as_pdf, color: Colors.red, size: 50);
  } else if (['doc', 'docx'].contains(ext)) {
    return const Icon(Icons.description, color: Colors.blue, size: 50);
  } else if (['ppt', 'pptx'].contains(ext)) {
    return const Icon(Icons.slideshow, color: Colors.deepOrange, size: 50);
  } else if (['xls', 'xlsx'].contains(ext)) {
    return const Icon(Icons.table_chart, color: Colors.green, size: 50);
  } else {
    return const Icon(Icons.insert_drive_file, color: Colors.grey, size: 50);
  }
}