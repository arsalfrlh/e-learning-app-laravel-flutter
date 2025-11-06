import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:elearning/models/course.dart';
import 'package:elearning/models/user.dart';
import 'package:elearning/pages/auth/login_page.dart';
import 'package:elearning/pages/student/course/order_course_page.dart';
import 'package:elearning/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ApiService apiService = ApiService();
  bool isLoading = false;
  List<Course> courseList = [];
  User? _student;

  @override
  void initState() {
    super.initState();
    fetchCourse();
    fetchUser();
  }

  Future<void> fetchCourse() async {
    setState(() {
      isLoading = true;
    });
    courseList = await apiService.allStudentCourse();
    setState(() {
      isLoading = false;
    });
  }

  void fetchUser() async {
    User? student = await apiService.currentUser();
    setState(() {
      _student = student;
    });
  }

  void _logout(BuildContext context) {
    AwesomeDialog(
      context: context,
      dialogType: DialogType.warning,
      animType: AnimType.bottomSlide,
      title: "Logout",
      desc: "Apakah Anda yakin ingin Logout?",
      btnOkOnPress: () async {
        await apiService.logout();
        Navigator.pushReplacement(
            context, MaterialPageRoute(builder: (context) => LoginPage()));
      },
      btnOkColor: Colors.orange,
      btnCancelOnPress: () {},
      btnCancelColor: Colors.green,
    ).show();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF7F0),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFFFF6F00),
        title: const Text(
          "Dashboard Student",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 20,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            onPressed: () => _logout(context),
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: fetchCourse,
        color: const Color(0xFFFF6F00),
        child: isLoading
            ? const Center(
                child: CircularProgressIndicator(color: Color(0xFFFF6F00)))
            : SafeArea(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _HeaderSection(
                        student: _student,
                      ),
                      const SizedBox(height: 16),
                      const _CategorySection(),
                      const SizedBox(height: 20),
                      _CourseSection(courseList: courseList, student: _student,),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}

class _HeaderSection extends StatelessWidget {
  _HeaderSection({this.student});
  User? student;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFF9800), Color(0xFFFF6F00)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Colors.orangeAccent,
            blurRadius: 10,
            offset: Offset(0, 4),
          )
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Selamat Datang ${student?.name}🎓",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "Tingkatkan pembelajaranmu hari ini!",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.school, size: 48, color: Colors.white),
        ],
      ),
    );
  }
}

class _CategorySection extends StatelessWidget {
  const _CategorySection();

  @override
  Widget build(BuildContext context) {
    final categories = [
      {'icon': Icons.book, 'text': 'Courses'},
      {'icon': Icons.star, 'text': 'Popular'},
      {'icon': Icons.assignment, 'text': 'Tasks'},
      {'icon': Icons.quiz, 'text': 'Quiz'},
      {'icon': Icons.play_circle, 'text': 'Videos'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Kategori",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 90,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final cat = categories[index];
              return Padding(
                padding: const EdgeInsets.only(right: 16),
                child: Column(
                  children: [
                    Container(
                      height: 60,
                      width: 60,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFE0B2),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(cat['icon'] as IconData,
                          color: const Color(0xFFFF6F00)),
                    ),
                    const SizedBox(height: 6),
                    Text(cat['text'] as String,
                        style: const TextStyle(fontSize: 13)),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _CourseSection extends StatelessWidget {
  final List<Course> courseList;
  final User? student;
  const _CourseSection({required this.courseList, this.student});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Kursus Populer 🔥",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        if (courseList.isEmpty)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(20.0),
              child: Text(
                "Belum ada kursus yang tersedia.",
                style: TextStyle(color: Colors.grey),
              ),
            ),
          )
        else
          GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: courseList.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisExtent: 240,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
            itemBuilder: (context, index) {
              final course = courseList[index];
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) =>
                              OrderCoursePage(course: course, student: student,)));
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 8,
                        offset: Offset(0, 3),
                      )
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(16)),
                        child: CachedNetworkImage(
                          imageUrl:
                              "http://10.0.2.2:8000/images/${course.thumbnail}",
                          height: 130,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorWidget: (context, url, error) => const Icon(
                              Icons.broken_image,
                              size: 80,
                              color: Colors.orange),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              course.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              "Rp ${course.price}",
                              style: const TextStyle(
                                color: Color(0xFFFF6F00),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Icon(Icons.star,
                                    size: 16, color: Colors.amber),
                                Text(
                                  "${course.transaksiCount} Terjual",
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              );
            },
          ),
      ],
    );
  }
}
