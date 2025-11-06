import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:elearning/models/course.dart';
import 'package:elearning/models/user.dart';
import 'package:elearning/pages/auth/login_page.dart';
import 'package:elearning/pages/instruktor/course/update_course_page.dart';
import 'package:elearning/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class InstruktorHomePage extends StatefulWidget {
  const InstruktorHomePage({super.key});

  @override
  State<InstruktorHomePage> createState() => _InstruktorHomePageState();
}

class _InstruktorHomePageState extends State<InstruktorHomePage> {
  final ApiService apiService = ApiService();
  List<Course> courseList = [];
  bool isLoading = false;
  User? _instruktor;

  @override
  void initState() {
    super.initState();
    fetchCourse();
    fetchInstruktor();
  }

  Future<void> fetchCourse() async {
    setState(() => isLoading = true);
    courseList = await apiService.allInstruktorCourse();
    setState(() => isLoading = false);
  }

  void fetchInstruktor() async {
    User? instruktor = await apiService.currentUser();
    setState(() {
      _instruktor = instruktor;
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

  void deleteCourse(BuildContext context, int courseID) {
    AwesomeDialog(
            context: context,
            dialogType: DialogType.warning,
            title: "Hapus Kursus",
            desc: "Apakah Anda Yakin akan menghapus Kursus ini?",
            btnOkOnPress: () async {
              final response = await ApiService().deleteCourse(courseID);
              if (response['success'] == true) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(response['message']),
                    backgroundColor: Colors.red.shade400,
                    duration: const Duration(seconds: 2),
                  ),
                );
                fetchCourse();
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
    final orange = const Color(0xFFFF7643);

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: orange,
        title: _instruktor == null
            ? const Text("Instruktur Dashboard")
            : Row(
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.white,
                    backgroundImage: _instruktor!.profile != null
                        ? NetworkImage(
                            "http://10.0.2.2:8000/images/${_instruktor!.profile!}")
                        : null,
                    child: _instruktor!.profile == null
                        ? const Icon(Icons.person, color: Colors.orange)
                        : null,
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Selamat datang,",
                        style: TextStyle(fontSize: 13, color: Colors.white70),
                      ),
                      Text(
                        _instruktor!.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          fontSize: 17,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
        actions: [
          const SizedBox(width: 10),
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            onPressed: () => _logout(context),
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: fetchCourse,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Statistik ringkas
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        //memanggil function _buildStatCard dan memasukan parameter(String, panjang model List<Course> convert sting, Icon, color)
                        _buildStatCard("Kursus", courseList.length.toString(),
                            Icons.menu_book_rounded, orange),
                        _buildStatCard(
                            "Siswa", "120", Icons.people_alt, orange),
                        _buildStatCard("Pendapatan", "Rp1,2jt",
                            Icons.attach_money_rounded, orange),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Chart Area dengan Background Putih dan Shadow Lembut
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Statistik Kursus Anda",
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        const SizedBox(height: 10),

                        // PIE CHART
                        Container(
                          width: double.infinity,
                          height: 220,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white, // background putih
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.08),
                                blurRadius: 10,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              const Text(
                                "Distribusi Status Kursus",
                                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                              ),
                              const SizedBox(height: 10),
                              Expanded(
                                child: PieChart(
                                  PieChartData(
                                    sectionsSpace: 2,
                                    centerSpaceRadius: 40,
                                    sections: _buildCourseStatusChart(),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 25),

                        // BAR CHART
                        Container(
                          width: double.infinity,
                          height: 280,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white, // background putih
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.08),
                                blurRadius: 10,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Penjualan per Kursus",
                                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                              ),
                              const SizedBox(height: 10),
                              Expanded(
                                child: BarChart(
                                  BarChartData(
                                    alignment: BarChartAlignment.spaceAround,
                                    maxY: (courseList
                                                .map((c) => c.transaksiCount.toDouble())
                                                .fold<double>(0, (a, b) => a > b ? a : b)) +
                                            5,
                                    titlesData: FlTitlesData(
                                      leftTitles: AxisTitles(
                                        sideTitles: SideTitles(showTitles: true),
                                      ),
                                      bottomTitles: AxisTitles(
                                        sideTitles: SideTitles(
                                          showTitles: true,
                                          getTitlesWidget: (double value, TitleMeta meta) {
                                            int index = value.toInt();
                                            if (index < 0 || index >= courseList.length) {
                                              return const SizedBox.shrink();
                                            }
                                            return Transform.rotate(
                                              angle: -0.5,
                                              child: Text(
                                                courseList[index].title.length > 8
                                                    ? "${courseList[index].title.substring(0, 8)}.."
                                                    : courseList[index].title,
                                                style: const TextStyle(fontSize: 10),
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                    ),
                                    borderData: FlBorderData(show: false),
                                    barGroups: courseList.asMap().entries.map((entry) {
                                      int index = entry.key;
                                      final course = entry.value;
                                      return BarChartGroupData(x: index, barRods: [
                                        BarChartRodData(
                                          toY: course.transaksiCount.toDouble(),
                                          color: Colors.orange,
                                          width: 16,
                                          borderRadius: BorderRadius.circular(4),
                                        ),
                                      ]);
                                    }).toList(),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),
                    const Text(
                      "Kursus Anda",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),

                    // Daftar Kursus
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: courseList.length,
                      itemBuilder: (context, index) {
                        final course = courseList[index];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 14),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 6,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: ListTile(
                            contentPadding: const EdgeInsets.all(12),
                            leading: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: CachedNetworkImage(
                                imageUrl:
                                    "http://10.0.2.2:8000/images/${course.thumbnail ?? ''}",
                                width: 70,
                                height: 70,
                                fit: BoxFit.cover,
                                errorWidget: (context, url, error) => Container(
                                  width: 70,
                                  height: 70,
                                  color: Colors.grey[200],
                                  child: const Icon(Icons.image_not_supported),
                                ),
                              ),
                            ),
                            title: Text(
                              course.title,
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 4),
                                if (course.status == 'published')
                                  Text(
                                    "Status: ${course.status}",
                                    style: const TextStyle(
                                        color: Colors.green, fontSize: 13),
                                  ),
                                if (course.status == 'draft')
                                  Text(
                                    "Status: ${course.status}",
                                    style: const TextStyle(
                                        color: Colors.orange, fontSize: 13),
                                  ),
                                if (course.status == 'rejected')
                                  Text(
                                    "Status: ${course.status}",
                                    style: const TextStyle(
                                        color: Colors.red, fontSize: 13),
                                  ),
                                const SizedBox(height: 2),
                                Text(
                                  "Terjual: ${course.transaksiCount}",
                                  style: TextStyle(color: orange, fontSize: 13),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  "Rp ${course.price}",
                                  style: const TextStyle(
                                      color: Colors.black54, fontSize: 13),
                                ),
                              ],
                            ),
                            trailing: PopupMenuButton(
                              icon: const Icon(Icons.more_vert),
                              itemBuilder: (context) => [
                                PopupMenuItem(
                                  child: const Text("Edit"),
                                  onTap: () {
                                    Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    UpdateCoursePage(
                                                        course: course)))
                                        .then((_) => fetchCourse());
                                  },
                                ),
                                PopupMenuItem(
                                  child: const Text("Hapus"),
                                  onTap: () => deleteCourse(context, course.id),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  List<PieChartSectionData> _buildCourseStatusChart() {
  int published = courseList.where((c) => c.status == 'published').length;
  int draft = courseList.where((c) => c.status == 'draft').length;
  int rejected = courseList.where((c) => c.status == 'rejected').length;
  int total = published + draft + rejected;
  if (total == 0) total = 1; // biar tidak division by zero

  return [
    PieChartSectionData(
      color: Colors.green,
      value: published / total * 100,
      title: "Published\n$published",
      radius: 60,
      titleStyle: const TextStyle(color: Colors.white, fontSize: 12),
    ),
    PieChartSectionData(
      color: Colors.orange,
      value: draft / total * 100,
      title: "Draft\n$draft",
      radius: 60,
      titleStyle: const TextStyle(color: Colors.white, fontSize: 12),
    ),
    PieChartSectionData(
      color: Colors.red,
      value: rejected / total * 100,
      title: "Rejected\n$rejected",
      radius: 60,
      titleStyle: const TextStyle(color: Colors.white, fontSize: 12),
    ),
  ];
}


  //membuat function yg akan mereturn widget flutter| dan function memiliki parameter(String, String, IconData, Color)
  Widget _buildStatCard(
      String title, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 30),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: color,
              ),
            ),
            Text(
              title,
              style: const TextStyle(color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }
}