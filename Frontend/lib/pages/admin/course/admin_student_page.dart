import 'package:cached_network_image/cached_network_image.dart';
import 'package:elearning/models/enrollment.dart';
import 'package:elearning/models/user.dart';
import 'package:elearning/pages/main/message_page.dart';
import 'package:flutter/material.dart';

class AdminStudentPage extends StatefulWidget {
  const AdminStudentPage({required this.enrollmentList, required this.admin});
  final List<Enrollment> enrollmentList;
  final User admin;

  @override
  State<AdminStudentPage> createState() => _AdminStudentPageState();
}

class _AdminStudentPageState extends State<AdminStudentPage> {
  @override
  Widget build(BuildContext context) {
    final course = widget.enrollmentList[0].course;

    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          // =================== APPBAR DENGAN GAMBAR DAN GRADIENT ===================
          SliverAppBar(
            pinned: true,
            expandedHeight: 260,
            backgroundColor: const Color(0xFFEF9920),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                course.title,
                style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  CachedNetworkImage(
                    imageUrl: "http://10.0.2.2:8000/images/${course.thumbnail}",
                    fit: BoxFit.cover,
                    errorWidget: (context, url, error) => const Icon(
                        Icons.broken_image,
                        size: 80,
                        color: Colors.white),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.black.withOpacity(0.5),
                          const Color(0xFFEF9920).withOpacity(0.6)
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // =================== DETAIL KONTEN ===================
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Deskripsi
                  Text(
                    course.deskripsi,
                    style: const TextStyle(
                      color: Colors.black87,
                      fontSize: 15,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Info Instruktur
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 20,
                        backgroundColor: Color(0xFFEF9920),
                        child: Icon(Icons.person_2, color: Colors.white),
                      ),
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            course.user.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          Text(
                            course.user.email,
                            style: const TextStyle(
                              color: Colors.black54,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      IconButton(onPressed: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context) => MessagePage(receiver: course.user, sender: widget.admin)));
                      }, icon: Icon(Icons.message_rounded, color: Colors.orange,))
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Tombol Mulai Belajar
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFEF9920),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        elevation: 3,
                      ),
                      onPressed: () {
                        // Navigator.push(
                        //     context,
                        //     MaterialPageRoute(
                        //         builder: (context) => LessonPage(
                        //             section: widget.course.section[0])));
                      },
                      icon: const Icon(Icons.play_circle_outline,
                          color: Colors.white),
                      label: const Text(
                        "Lihat Pembelajaran",
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Judul Bagian
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Daftar Siswa",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFEF9920),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFFEF9920).withOpacity(0.2),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          "${widget.enrollmentList.length} Siswa",
                          style: const TextStyle(
                            color: Color(0xFFEF9920),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Daftar Section
                  ...List.generate(
                    widget.enrollmentList.length,
                    (index) => _StudentCard(student: widget.enrollmentList[index].user, admin: widget.admin,),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// =================== WIDGET SECTION CARD ===================
class _StudentCard extends StatelessWidget {
  final User student;
  final User admin;
  const _StudentCard({required this.student, required this.admin});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shadowColor: const Color(0xFFEF9920).withOpacity(0.3),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.only(bottom: 16),
      child: ListTile(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        leading: Container(
          height: 46,
          width: 46,
          decoration: BoxDecoration(
            color: const Color(0xFFEF9920).withOpacity(0.2),
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(Icons.menu_book_rounded,
              color: Color(0xFFEF9920), size: 24),
        ),
        title: Text(
          "Nama: ${student.name}",
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        subtitle: Text(
          "Email: ${student.email}",
          style: const TextStyle(color: Colors.black54),
        ),
        trailing:
            IconButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context) => MessagePage(receiver: student, sender: admin)));
            }, icon: Icon(Icons.message_rounded, color: Color(0xFFEF9920),)),
        onTap: () {
          // Navigator.push(
          //     context,
          //     MaterialPageRoute(
          //         builder: (context) => LessonPage(section: section)));
        },
      ),
    );
  }
}
