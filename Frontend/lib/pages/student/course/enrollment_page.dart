import 'package:cached_network_image/cached_network_image.dart';
import 'package:elearning/models/enrollment.dart';
import 'package:elearning/pages/student/course/course_page.dart';
import 'package:elearning/services/api_service.dart';
import 'package:flutter/material.dart';

class EnrollmentPage extends StatefulWidget {
  const EnrollmentPage({super.key});

  @override
  State<EnrollmentPage> createState() => _EnrollmentPageState();
}

class _EnrollmentPageState extends State<EnrollmentPage> {
  final ApiService apiService = ApiService();
  List<Enrollment> enrollmentList = [];
  List<Enrollment> filteredList = [];
  bool isLoading = false;
  String searchQuery = '';
  String filterStatus = 'Semua';

  @override
  void initState() {
    super.initState();
    fetchEnrollment();
  }

  Future<void> fetchEnrollment() async {
    setState(() => isLoading = true);
    final data = await apiService.studentAllEnrollment();
    setState(() {
      enrollmentList = data;
      filteredList = data;
      isLoading = false;
    });
  }

  void filterCourses(String query) {
    setState(() {
      searchQuery = query.toLowerCase();
      filteredList = enrollmentList.where((e) {
        final title = e.course.title.toLowerCase();
        return title.contains(searchQuery);
      }).toList();
    });
  }

  void filterByStatus(String value) {
    setState(() {
      filterStatus = value;
      if (value == 'Semua') {
        filteredList = enrollmentList;
      } else {
        filteredList = enrollmentList.where((e) => e.status == value).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF7A00),
        elevation: 0,
        title: const Text("Kursus Saya",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: RefreshIndicator(
        onRefresh: fetchEnrollment,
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

                      // 📚 List of enrollments
                      filteredList.isEmpty
                          ? const Padding(
                              padding: EdgeInsets.only(top: 50),
                              child: Text("Tidak ada kursus ditemukan 😢",
                                  style: TextStyle(
                                      fontSize: 16, color: Colors.grey)),
                            )
                          : ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: filteredList.length,
                              itemBuilder: (context, index) {
                                final enrollment = filteredList[index];
                                return _buildCourseCard(enrollment);
                              },
                            ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }

  Widget _buildCourseCard(Enrollment enrollment) {
    final course = enrollment.course;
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
                  builder: (course) => CoursePage(course: enrollment.course)));
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
                      _buildInfoIcon(Icons.person, course.user.name),
                      _buildInfoIcon(Icons.library_books,
                          "${course.sectionCount ?? 0} Bagian"),
                      _buildStatusBadge(enrollment.status),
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
    Color color = status == "active" ? Colors.green : Colors.redAccent;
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
