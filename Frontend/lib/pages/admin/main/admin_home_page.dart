import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:elearning/models/course.dart';
import 'package:elearning/models/user.dart';
import 'package:elearning/pages/auth/login_page.dart';
import 'package:elearning/pages/instruktor/course/tambah_course_page.dart';
import 'package:elearning/services/api_service.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class AdminHomePage extends StatefulWidget {
  const AdminHomePage({super.key});

  @override
  State<AdminHomePage> createState() => _AdminHomePageState();
}

class _AdminHomePageState extends State<AdminHomePage> {
  final ApiService apiService = ApiService();
  List<Course> courseList = [];
  bool isLoading = false;
  User? _admin;

  @override
  void initState() {
    super.initState();
    fetchCourse();
    fetchAdmin();
  }

  Future<void> fetchCourse() async {
    setState(() => isLoading = true);
    courseList = await apiService.allAdminCourse();
    setState(() => isLoading = false);
  }

  void fetchAdmin() async {
    User? admin = await apiService.currentUser();
    setState(() => _admin = admin);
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
    final orange = const Color(0xFFFF8C00);

    return Scaffold(
      backgroundColor: Colors.orange.shade50,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: orange,
        title: _admin == null
            ? const Text("Dashboard Admin",
                style: TextStyle(fontWeight: FontWeight.bold))
            : Row(
                children: [
                  CircleAvatar(
                    radius: 22,
                    backgroundColor: Colors.white,
                    backgroundImage: _admin!.profile != null
                        ? NetworkImage(
                            "http://10.0.2.2:8000/images/${_admin!.profile!}")
                        : null,
                    child: _admin!.profile == null
                        ? const Icon(Icons.person, color: Colors.orange)
                        : null,
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Selamat Datang,",
                        style: TextStyle(fontSize: 12, color: Colors.white70),
                      ),
                      Text(
                        _admin!.name,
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
          IconButton(
            icon: const Icon(Icons.add_circle_outline, color: Colors.white),
            tooltip: "Tambah Kursus",
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const TambahCoursePage()),
              ).then((_) => fetchCourse());
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            tooltip: "Logout",
            onPressed: () => _logout(context),
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator(color: Colors.orange))
          : RefreshIndicator(
              onRefresh: fetchCourse,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // === Ringkasan Statistik ===
                    const Text(
                      "Statistik Umum",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildStatCard(
                          "Total Kursus",
                          courseList.length.toString(),
                          Icons.menu_book_rounded,
                          orange,
                        ),
                        _buildStatCard(
                          "Total Siswa",
                          "120",
                          Icons.people_alt_rounded,
                          Colors.teal,
                        ),
                        _buildStatCard(
                          "Total Instruktur",
                          "25",
                          Icons.person_4_rounded,
                          Colors.indigo,
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // === Bagian Chart / Analitik ===
                    Container(
                      height: 260,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white, // ✅ background putih
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Pendapatan per Kursus (Rp)",
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                          ),
                          const SizedBox(height: 10),
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.orange.shade50,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              padding: const EdgeInsets.all(8),
                              child: courseList.isEmpty
                                  ? const Center(
                                      child: Text(
                                        "Belum ada data kursus",
                                        style: TextStyle(color: Colors.black54),
                                      ),
                                    )
                                  : BarChart(
                                      BarChartData(
                                        borderData: FlBorderData(show: false),
                                        gridData: FlGridData(show: false),
                                        titlesData: FlTitlesData(
                                          leftTitles: const AxisTitles(
                                            sideTitles: SideTitles(showTitles: true, reservedSize: 35),
                                          ),
                                          bottomTitles: AxisTitles(
                                            sideTitles: SideTitles(
                                              showTitles: true,
                                              getTitlesWidget: (value, meta) {
                                                final index = value.toInt();
                                                if (index < 0 || index >= courseList.length) {
                                                  return Container();
                                                }
                                                return Transform.rotate(
                                                  angle: -0.8, // miring sedikit biar muat
                                                  child: Text(
                                                    courseList[index].title.length > 10
                                                        ? "${courseList[index].title.substring(0, 10)}..."
                                                        : courseList[index].title,
                                                    style: const TextStyle(fontSize: 11),
                                                  ),
                                                );
                                              },
                                            ),
                                          ),
                                          rightTitles:
                                              const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                                          topTitles:
                                              const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                                        ),
                                        barGroups: List.generate(courseList.length, (index) {
                                          final course = courseList[index];
                                          final income =
                                              (course.price * course.transaksiCount).toDouble();
                                          return BarChartGroupData(
                                            x: index,
                                            barRods: [
                                              BarChartRodData(
                                                toY: income,
                                                color: Colors.orange,
                                                width: 18,
                                                borderRadius: BorderRadius.circular(6),
                                                backDrawRodData: BackgroundBarChartRodData(
                                                  show: true,
                                                  toY: income * 1.2,
                                                  color: Colors.grey.shade200,
                                                ),
                                              ),
                                            ],
                                          );
                                        }),
                                      ),
                                    ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // === Daftar Kursus ===
                    const Text(
                      "Daftar Kursus",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),

                    if (courseList.isEmpty)
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.all(40.0),
                          child: Column(
                            children: const [
                              Icon(Icons.menu_book_outlined,
                                  size: 60, color: Colors.grey),
                              SizedBox(height: 10),
                              Text(
                                "Belum ada kursus yang ditambahkan",
                                style: TextStyle(color: Colors.black54),
                              ),
                            ],
                          ),
                        ),
                      ),

                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: courseList.length,
                      itemBuilder: (context, index) {
                        final course = courseList[index];
                        final instructor = course.user;

                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: const EdgeInsets.only(bottom: 14),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(18),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.06),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: ListTile(
                            contentPadding: const EdgeInsets.all(14),
                            leading: Stack(
                              alignment: Alignment.bottomRight,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: CachedNetworkImage(
                                    imageUrl:
                                        "http://10.0.2.2:8000/images/${course.thumbnail ?? ''}",
                                    width: 70,
                                    height: 70,
                                    fit: BoxFit.cover,
                                    errorWidget: (context, url, error) =>
                                        Container(
                                      width: 70,
                                      height: 70,
                                      color: Colors.grey[200],
                                      child: const Icon(
                                          Icons.image_not_supported,
                                          color: Colors.grey),
                                    ),
                                  ),
                                ),
                                // === Avatar Instruktur Kecil di Pojok ===
                                if (instructor.profile != null)
                                  Positioned(
                                    bottom: 2,
                                    right: 2,
                                    child: CircleAvatar(
                                      radius: 12,
                                      backgroundColor: Colors.white,
                                      child: CircleAvatar(
                                        radius: 10,
                                        backgroundImage: NetworkImage(
                                          "http://10.0.2.2:8000/images/${instructor.profile!}",
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                            title: Text(
                              course.title,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                            subtitle: Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // === Info Instruktur ===
                                  Row(
                                    children: [
                                      CircleAvatar(
                                        radius: 10,
                                        backgroundColor: Colors.orange.shade100,
                                        backgroundImage: instructor.profile !=
                                                null
                                            ? NetworkImage(
                                                "http://10.0.2.2:8000/images/${instructor.profile!}")
                                            : null,
                                        child: instructor.profile == null
                                            ? const Icon(Icons.person,
                                                size: 14, color: Colors.orange)
                                            : null,
                                      ),
                                      const SizedBox(width: 6),
                                      Expanded(
                                        child: Text(
                                          instructor.name,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 13,
                                            color: Colors.black87,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),

                                  // === Info Kursus ===
                                  Text(
                                    "Status: ${course.status}",
                                    style: TextStyle(
                                      color: _statusColor(course.status),
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Text(
                                    "Terjual: ${course.transaksiCount}",
                                    style:
                                        TextStyle(color: orange, fontSize: 13),
                                  ),
                                  Text(
                                    "Rp ${course.price}",
                                    style: const TextStyle(
                                        color: Colors.black54, fontSize: 13),
                                  ),
                                ],
                              ),
                            ),
                            trailing: PopupMenuButton(
                              icon: const Icon(Icons.more_vert),
                              itemBuilder: (context) => [
                                PopupMenuItem(
                                  child: const Text("Publish"),
                                  onTap: () async {
                                    await apiService.adminCourseConfirm(
                                        course.id, "published");
                                    await fetchCourse();
                                  },
                                ),
                                PopupMenuItem(
                                  child: const Text("Reject"),
                                  onTap: () async {
                                    await apiService.adminCourseConfirm(
                                        course.id, "rejected");
                                    await fetchCourse();
                                  },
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

  Color _statusColor(String status) {
    switch (status) {
      case 'published':
        return Colors.green;
      case 'draft':
        return Colors.orange;
      case 'rejected':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  Widget _buildStatCard(
      String title, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 26),
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: color,
              ),
            ),
            Text(
              title,
              style: const TextStyle(color: Colors.black54, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}
