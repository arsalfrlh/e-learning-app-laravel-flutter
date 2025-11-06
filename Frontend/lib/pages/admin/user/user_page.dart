import 'package:cached_network_image/cached_network_image.dart';
import 'package:elearning/models/user.dart';
import 'package:elearning/pages/main/message_page.dart';
import 'package:elearning/services/api_service.dart';
import 'package:flutter/material.dart';

class UserPage extends StatefulWidget {
  const UserPage({super.key});

  @override
  State<UserPage> createState() => _UserPageState();
}

class _UserPageState extends State<UserPage> {
  final ApiService apiService = ApiService();
  List<User> adminList = [];
  List<User> instruktorList = [];
  List<User> studentList = [];
  bool isLoading = false;
  User? _admin;

  @override
  void initState() {
    super.initState();
    fetchUserList();
    fetchAdmin();
  }

  Future<void> fetchUserList() async {
    setState(() => isLoading = true);
    final response = await apiService.getAllUser();
    if (response['success'] == true) {
      adminList =
          (response['data']['admin'] as List).map((e) => User.fromJson(e)).toList();
      instruktorList = (response['data']['instruktor'] as List)
          .map((e) => User.fromJson(e))
          .toList();
      studentList = (response['data']['student'] as List)
          .map((e) => User.fromJson(e))
          .toList();
    }
    setState(() => isLoading = false);
  }

  void fetchAdmin() async {
    User? admin = await apiService.currentUser();
    setState(() => _admin = admin);
  }

  @override
  Widget build(BuildContext context) {
    const orange = Color(0xFFFF9800);

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: orange,
        title: const Text(
          "Daftar Pengguna",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: false,
        elevation: 2,
      ),
      body: _admin == null
          ? const Center(child: CircularProgressIndicator(color: orange))
          : RefreshIndicator(
              color: orange,
              onRefresh: fetchUserList,
              child: isLoading
                  ? const Center(child: CircularProgressIndicator(color: orange))
                  : ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.all(16),
                      children: [
                        // 🔍 Search Bar
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(50),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.orange.withOpacity(0.2),
                                blurRadius: 6,
                                offset: const Offset(0, 2),
                              )
                            ],
                          ),
                          child: TextFormField(
                            decoration: InputDecoration(
                              hintText: "Cari pengguna...",
                              prefixIcon: const Icon(Icons.search, color: orange),
                              border: InputBorder.none,
                              contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 14),
                            ),
                            onChanged: (value) {},
                          ),
                        ),

                        const SizedBox(height: 24),
                        _buildSectionTitle("👑 Daftar Admin"),
                        ...adminList.map((user) => UserCard(user: user, sender: _admin!)),

                        const SizedBox(height: 24),
                        _buildSectionTitle("📚 Daftar Instruktor"),
                        ...instruktorList.map((user) => UserCard(user: user, sender: _admin!)),

                        const SizedBox(height: 24),
                        _buildSectionTitle("🎓 Daftar Student"),
                        ...studentList.map((user) => UserCard(user: user, sender: _admin!)),
                      ],
                    ),
            ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 18,
          color: Color(0xFFFF9800),
        ),
      ),
    );
  }
}

class UserCard extends StatelessWidget {
  final User user;
  final User sender;

  const UserCard({super.key, required this.user, required this.sender});

  @override
  Widget build(BuildContext context) {
    const orange = Color(0xFFFF9800);

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => MessagePage(receiver: user, sender: sender)),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: orange.withOpacity(0.15),
              blurRadius: 8,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(40),
              child: CachedNetworkImage(
                imageUrl: "http://10.0.2.2:8000/images/${user.profile ?? 'default.png'}",
                width: 55,
                height: 55,
                fit: BoxFit.cover,
                errorWidget: (context, url, error) =>
                    const Icon(Icons.person, color: orange, size: 55),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    user.name,
                    style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    user.email,
                    style: TextStyle(color: Colors.grey[600], fontSize: 13),
                  ),
                  if (user.role == "instructor")
                    Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Row(
                        children: [
                          const Icon(Icons.menu_book_rounded,
                              size: 16, color: orange),
                          const SizedBox(width: 4),
                          Text("${user.courseCount ?? 0} Kursus",
                              style: const TextStyle(
                                  fontSize: 13, color: orange)),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.message_rounded, color: orange),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) =>
                          MessagePage(receiver: user, sender: sender)),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
