import 'package:cached_network_image/cached_network_image.dart';
import 'package:elearning/models/course.dart';
import 'package:elearning/models/user.dart';
import 'package:elearning/pages/admin/course/admin_student_page.dart';
import 'package:elearning/pages/instruktor/course/instruktor_student_page.dart';
import 'package:elearning/services/api_service.dart';
import 'package:flutter/material.dart';

class AdminCoursePage extends StatefulWidget {
  const AdminCoursePage({super.key});

  @override
  State<AdminCoursePage> createState() => _AdminCoursePageState();
}

class _AdminCoursePageState extends State<AdminCoursePage> {
  final ApiService apiService = ApiService();
  List<Course> courseList = [];
  List<Course> filteredList = [];
  bool isLoading = false;
  String searchQuery = '';
  String filterStatus = 'Semua';
  User? _admin;

  @override
  void initState() {
    super.initState();
    fetchCourse();
    fetchUser();
  }

  Future<void> fetchCourse() async {
    setState(() => isLoading = true);
    final data = await apiService.allAdminCourse();
    setState(() {
      courseList = data;
      filteredList = data;
      isLoading = false;
    });
  }

  void filterCourses(String query) {
    setState(() {
      searchQuery = query.toLowerCase();
      filteredList = courseList.where((e) {
        final title = e.title.toLowerCase();
        return title.contains(searchQuery);
      }).toList();
    });
  }

  void filterByStatus(String value) {
    setState(() {
      filterStatus = value;
      if (value == 'Semua') {
        filteredList = courseList;
      } else {
        filteredList = courseList.where((e) => e.status == value).toList();
      }
    });
  }

  void fetchUser()async{
    User? admin = await apiService.currentUser();
    setState(() {
      _admin = admin;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF7A00),
        elevation: 0,
        title: const Text("Semua Kursus Instruktor",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: _admin == null
      ? Center(child: CircularProgressIndicator(),)
      : RefreshIndicator(
        onRefresh: fetchCourse,
        color: Colors.orange,
        child: isLoading
            ? const Center(
                child: CircularProgressIndicator(color: Colors.orange))
            : SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      // 🔍 Search bar
                      TextField(
                        onChanged: filterCourses,
                        decoration: InputDecoration(
                          hintText: "Cari kursus...",
                          prefixIcon:
                              const Icon(Icons.search, color: Colors.orange),
                          filled: true,
                          fillColor: Colors.orange.withOpacity(0.05),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),

                      // 🎛️ Filter dropdown
                      Align(
                        alignment: Alignment.centerRight,
                        child: DropdownButton<String>(
                          value: filterStatus,
                          items: const [
                            DropdownMenuItem(
                              value: 'Semua',
                              child: Text('Semua Status'),
                            ),
                            DropdownMenuItem(
                              value: 'active',
                              child: Text('Aktif'),
                            ),
                            DropdownMenuItem(
                              value: 'expired',
                              child: Text('Kedaluwarsa'),
                            ),
                          ],
                          onChanged: (value) => filterByStatus(value!),
                          dropdownColor: Colors.white,
                          icon: const Icon(Icons.filter_alt,
                              color: Colors.orange),
                          underline: const SizedBox(),
                        ),
                      ),
                      const SizedBox(height: 10),

                      // 📚 List of courses
                      filteredList.isEmpty
                          ? const Padding(
                              padding: EdgeInsets.only(top: 50),
                              child: Text("Belum membuat Kursus 😢",
                                  style: TextStyle(
                                      fontSize: 16, color: Colors.grey)),
                            )
                          : ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: filteredList.length,
                              itemBuilder: (context, index) {
                                final course = filteredList[index];
                                //di list view builder harus ada return atau () => _buildCourseCard(course);
                                return _buildCourseCard(course, _admin!); //memanggil function _buildCourseCard| dan function berisi parameter model Course
                              },
                            ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }

  //membuat function return Widget _buildCourseCard| berisis parameter Model Course
  Widget _buildCourseCard(Course course, User admin) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.orange.shade50,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.orange.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => AdminStudentPage(enrollmentList: course.enrollment, admin: admin,)));
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PopupMenuButton(
              icon: Icon(Icons.more_vert),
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
              ],),
            // 🖼 Thumbnail
            ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(16)),
              child: CachedNetworkImage(
                imageUrl: "http://10.0.2.2:8000/images/${course.thumbnail}",
                fit: BoxFit.cover,
                height: 180,
                width: double.infinity,
                errorWidget: (context, url, error) => const Icon(
                    Icons.broken_image,
                    size: 100,
                    color: Colors.grey),
              ),
            ),

            // 🧾 Course info
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(course.title,
                      style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87)),
                  const SizedBox(height: 6),
                  Text(course.deskripsi,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: Colors.grey[700], fontSize: 14)),
                  const SizedBox(height: 10),

                  // 📊 Detail info bar
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildInfoIcon(Icons.person_4_rounded, course.user.name),
                      _buildInfoIcon(Icons.library_books,
                          "${course.sectionCount ?? 0} Bagian"),
                      _buildInfoIcon(Icons.person,
                          "${course.enrollment.length ?? 0} Siswa"),
                      _buildStatusBadge(course.status),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoIcon(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: Colors.orange, size: 18),
        const SizedBox(width: 4),
        Text(text, style: const TextStyle(fontSize: 13, color: Colors.black87)),
      ],
    );
  }

  Widget _buildStatusBadge(String status) {
    Color color = status == "published" ? Colors.green : Colors.redAccent;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        status.toUpperCase(),
        style:
            TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12),
      ),
    );
  }
}
