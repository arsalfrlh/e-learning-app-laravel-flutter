import 'dart:convert';
import 'dart:io';

import 'package:elearning/models/chat.dart';
import 'package:elearning/models/course.dart';
import 'package:elearning/models/enrollment.dart';
import 'package:elearning/models/payment.dart';
import 'package:elearning/models/section.dart';
import 'package:elearning/models/user.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  final String baseUrl = "http://10.0.2.2:8000/api";

  //AUTH
  Future<User?> currentUser()async{
    final key = await SharedPreferences.getInstance();
    final token = key.getString("token");

    try{
      final response = await http.get(Uri.parse("$baseUrl/user"),
      headers: {"Authorization": "Bearer $token"});

      if(response.statusCode == 200){
        return User.fromJson(json.decode(response.body));
      }else{
        return null;
      }
    }catch(e){
      throw Exception(e);
    }
  }

  Future<Map<String, dynamic>> login(String email, String password)async{
    try{
      final response = await http.post(Uri.parse("$baseUrl/login"),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        "email": email,
        "password": password
      }));

      if(response.statusCode == 200){
        return json.decode(response.body);
      }else{
        return{
          "success": false,
          "message": json.decode(response.body)
        };
      }
    }catch(e){
      return{
        "success": false,
        "message": e
      };
    }
  }

  Future<Map<String, dynamic>> register(String name, String email, String password, String bio, XFile? profile)async{
    try{
      final request = http.MultipartRequest("POST", Uri.parse("$baseUrl/register"));
      request.fields['name'] = name;
      request.fields['email'] = email;
      request.fields['password'] = password;
      if(bio.isNotEmpty){
        request.fields['bio'] = bio;
      }
      if(profile != null){
        request.files.add(await http.MultipartFile.fromPath("profile", profile.path));
      }

      final response = await request.send();
      final responseData = await http.Response.fromStream(response);
      if(response.statusCode == 200){
        return json.decode(responseData.body);
      }else{
        return{
          "success": false,
          "message": json.decode(responseData.body)
        };
      }
    }catch(e){
      return{
        "success": false,
        "message": e
      };
    }
  }

  Future<void> logout()async{
    final key = await SharedPreferences.getInstance();
    final token = key.getString("token");

    try{
      await http.post(Uri.parse("$baseUrl/logout"),
      headers: {
        "Authorization": "Bearer $token"
      });

      await key.remove("token");
      await key.remove("statusLogin");
      await key.remove("role");
    }catch(e){
      throw Exception(e);
    }
  }

  //INSTRUKTOR
  Future<List<Course>> allInstruktorCourse()async{
    final key = await SharedPreferences.getInstance();
    final token = key.getString("token");

    try{
      final response = await http.get(Uri.parse("$baseUrl/instruktor/course"),
      headers: {"Authorization": "Bearer $token"});

      if(response.statusCode == 200){
        final List<dynamic> data = json.decode(response.body)['data'];
        return data.map((item) => Course.fromJson(item)).toList();
      }else{
        throw Exception(json.decode(response.body));
      }
    }catch(e){
      throw Exception(e);
    }
  }

  Future<Map<String, dynamic>> addCourse(Course course, XFile thumbnail)async{
    final key = await SharedPreferences.getInstance();
    final token = key.getString("token");

    try{
      final request = http.MultipartRequest("POST", Uri.parse("$baseUrl/instruktor/course/tambah"));
      request.headers.addAll({"Authorization": "Bearer $token"});
      request.fields['title'] = course.title;
      request.fields['description'] = course.deskripsi;
      request.fields['price'] = course.price.toString();
      request.files.add(await http.MultipartFile.fromPath("thumbnail", thumbnail.path));

      final response = await request.send();
      final responseData = await http.Response.fromStream(response);
      if(response.statusCode == 200){
        return json.decode(responseData.body);
      }else{
        return{
          "success": false,
          "message": json.decode(responseData.body)
        };
      }
    }catch(e){
      return{
        "success": false,
        "message": e
      };
    }
  }

  Future<Map<String, dynamic>> addSection(int courseID, List<Map<String, String>> section)async{
    final key = await SharedPreferences.getInstance();
    final token = key.getString("token");

    try{
      final response = await http.post(Uri.parse("$baseUrl/instruktor/course/section/tambah"),
      headers: {
        "Authorization": "Bearer $token",
        'Content-Type': 'application/json'
      },
      body: json.encode({
        "id_course": courseID,
        "section": section
      }));

      if(response.statusCode == 200){
        return json.decode(response.body);
      }else{
        return{
          "success": false,
          "message": json.decode(response.body)
        };
      }
    }catch(e){
      return{
        "success": false,
        "message": e
      };
    }
  }

  Future<Map<String, dynamic>> addLesson(List<Map<String, dynamic>> lesson, List<File> content)async{
    final key = await SharedPreferences.getInstance();
    final token = key.getString("token");

    try{
      final request = http.MultipartRequest("POST", Uri.parse("$baseUrl/instruktor/course/lesson/tambah"));
      request.headers.addAll({
        "Authorization": "Bearer $token",
        "Accept": "application/json",});
      request.fields['lesson'] = json.encode(lesson);
      for(int i = 0; i < content.length; i++){
        request.files.add(await http.MultipartFile.fromPath("content[]", content[i].path));
      }

      final response = await request.send();
      final responseData = await http.Response.fromStream(response);

      if(response.statusCode == 200){
        return json.decode(responseData.body);
      }else{
        return{
          "success": false,
          "message": json.decode(responseData.body)
        };
      }
    }catch(e){
      return{
        "success": false,
        "message": e
      };
    }
  }

  Future<Map<String, dynamic>> updateCourse(Course course, XFile? thumbnail)async{
    final key = await SharedPreferences.getInstance();
    final token = key.getString("token");

    try{
      final request = http.MultipartRequest("POST", Uri.parse("$baseUrl/instruktor/course/update"));
      request.headers.addAll({"Authorization": "Bearer $token"});
      request.fields['id_course'] = course.id.toString();
      request.fields['title'] = course.title;
      request.fields['description'] = course.deskripsi;
      request.fields['price'] = course.price.toString();
      if(thumbnail != null){
        request.files.add(await http.MultipartFile.fromPath("thumbnail", thumbnail.path));
      }

      final response = await request.send();
      final responseData = await http.Response.fromStream(response);

      if(response.statusCode == 200){
        return json.decode(responseData.body);
      }else{
        return{
          "success": false,
          "message": json.decode(responseData.body)
        };
      }
    }catch(e){
      return{
        "success": false,
        "message": e
      };
    }
  }
  
  Future<Map<String, dynamic>> sectionLessonUpdate(Section section, List<Map<String, dynamic>> lesson, List<Map<String, String>> oldContent, List<File> content)async{
    final key = await SharedPreferences.getInstance();
    final token = key.getString("token");

    try{
      final request = http.MultipartRequest("POST", Uri.parse("$baseUrl/instruktor/course/section/lesson/update"));
      request.headers.addAll({"Authorization": "Bearer $token"});
      request.fields['id_section'] = section.id.toString();
      request.fields['title'] = section.title;
      request.fields['lesson'] = json.encode(lesson);
      request.fields['old_content'] = json.encode(oldContent);
      if(content.isNotEmpty){
        for(int i = 0; i < content.length; i++){
          request.files.add(await http.MultipartFile.fromPath("content[]", content[i].path));
        }
      }

      final response = await request.send();
      final responseData = await http.Response.fromStream(response);
      print(json.decode(responseData.body));
      if(response.statusCode == 200){
        return json.decode(responseData.body);
      }else{
        return{
          "success": false,
          "message": json.decode(responseData.body)
        };
      }
    }catch(e){
      return{
        "success": false,
        "message": e
      };
    }
  }

  Future<Map<String, dynamic>> deleteCourse(int courseID)async{
    final key = await SharedPreferences.getInstance();
    final token = key.getString("token");

    try{
      final response = await http.delete(Uri.parse("$baseUrl/instruktor/course/destroy/$courseID"),
      headers: {"Authorization": "Bearer $token"});

      if(response.statusCode == 200){
        return json.decode(response.body);
      }else{
        return{
          "success": false,
          "message": json.decode(response.body)
        };
      }
    }catch(e){
      return{
        "success": false,
        "message": e
      };
    }
  }

  Future<Map<String, dynamic>> deleteSectionLesson(int sectionID)async{
    final key = await SharedPreferences.getInstance();
    final token = key.getString("token");

    try{
      final response = await http.delete(Uri.parse("$baseUrl/instruktor/course/section/lesson/destroy/$sectionID"),
      headers: {"Authorization": "Bearer $token"});

      if(response.statusCode == 200){
        return json.decode(response.body);
      }else{
        return{
          "success": false,
          "message": json.decode(response.body)
        };
      }
    }catch(e){
      return{
        "success": false,
        "message": e
      };
    }
  }

  //ADMIN
  Future<List<Course>> allAdminCourse()async{
    final key = await SharedPreferences.getInstance();
    final token = key.getString("token");

    try{
      final response = await http.get(Uri.parse("$baseUrl/admin/course"),
      headers: {"Authorization": "Bearer $token"});

      if(response.statusCode == 200){
        final List<dynamic> data = json.decode(response.body)['data'];
        return data.map((item) => Course.fromJson(item)).toList();
      }else{
        throw Exception(json.decode(response.body));
      }
    }catch(e){
      throw Exception(e);
    }
  }

  Future<void> adminCourseConfirm(int courseID, String status)async{
    final key = await SharedPreferences.getInstance();
    final token = key.getString("token");

    try{
      await http.put(Uri.parse("$baseUrl/admin/course/confirm"),
      headers: {
        "Authorization": "Bearer $token",
        'Content-Type': 'application/json'
      },
      body: json.encode({
        "id_course": courseID,
        "status": status
      }));
    }catch(e){
      throw Exception(e);
    }
  }

  Future<Map<String, dynamic>> getAllUser()async{
    final key = await SharedPreferences.getInstance();
    final token = key.getString("token");

    try{
      final response = await http.get(Uri.parse("$baseUrl/admin/user"),
      headers: {"Authorization": "Bearer $token"});

      if(response.statusCode == 200){
        return json.decode(response.body);
      }else{
        return{
          "success": false,
          "message": json.decode(response.body)
        };
      }
    }catch(e){
      return{
        "success": false,
        "message": e
      };
    }
  }

  Future<List<Payment>> allPaymentAdmin()async{
    final key = await SharedPreferences.getInstance();
    final token = key.getString("token");

    try{
      final response = await http.get(Uri.parse("$baseUrl/admin/payment"),
      headers: {"Authorization": "Bearer $token"});

      if(response.statusCode == 200){
        final List<dynamic> data = json.decode(response.body)['data'];
        return data.map((item) => Payment.fromJson(item)).toList();
      }else{
        throw Exception(json.decode(response.body));
      }
    }catch(e){
      throw Exception(e);
    }
  }

  //STUDENT
  Future<List<Course>> allStudentCourse()async{
    final key = await SharedPreferences.getInstance();
    final token = key.getString("token");

    try{
      final response = await http.get(Uri.parse("$baseUrl/student/course"),
      headers: {"Authorization": "Bearer $token"});

      if(response.statusCode == 200){
        final List<dynamic> data = json.decode(response.body)['data'];
        return data.map((item) => Course.fromJson(item)).toList();
      }else{
        throw Exception(json.decode(response.body));
      }
    }catch(e){
      throw Exception(e);
    }
  }

  Future<Map<String, dynamic>> studentOrderCourse(int courseID, String paymentType, String bank, String store)async{
    final key = await SharedPreferences.getInstance();
    final token = key.getString("token");

    try{
      final response = await http.post(Uri.parse("$baseUrl/student/payment/course/order"),
      headers: {
        "Authorization": "Bearer $token",
        'Content-Type': 'application/json'
      },
      body: json.encode({
        "id_course": courseID,
        "payment_type": paymentType,
        "bank": bank,
        "store": store
      }));

      if(response.statusCode == 200){
        return json.decode(response.body);
      }else{
        return{
          "success": false,
          "message": json.decode(response.body)
        };
      }
    }catch(e){
      return{
        "success": false,
        "message": e
      };
    }
  }

  Future<List<Payment>> studentAllPayment()async{
    final key = await SharedPreferences.getInstance();
    final token = key.getString("token");

    try{
      final response = await http.get(Uri.parse("$baseUrl/student/payment"),
      headers: {"Authorization": "Bearer $token"});

      if(response.statusCode == 200){
        final List<dynamic> data = json.decode(response.body)['data'];
        return data.map((item) => Payment.fromJson(item)).toList();
      }else{
        throw Exception(json.decode(response.body));
      }
    }catch(e){
      throw Exception(e);
    }
  }

  Future<Map<String, dynamic>> cekStatus(String orderID)async{
    final key = await SharedPreferences.getInstance();
    final token = key.getString("token");

    try{
      final response = await http.get(Uri.parse("$baseUrl/student/payment/status?order_id=$orderID"),
      headers: {"Authorization": "Bearer $token"});
      
      if(response.statusCode == 200){
        return json.decode(response.body);
      }else{
        return{
          "success": false,
          "message": json.decode(response.body)
        };
      }
    }catch(e){
      return{
        "success": false,
        "message": e
      };
    }
  }

  Future<List<Enrollment>> studentAllEnrollment()async{
    final key = await SharedPreferences.getInstance();
    final token = key.getString("token");
    
    try{
      final response = await http.get(Uri.parse("$baseUrl/student/course/enrollment"),
      headers: {"Authorization": "Bearer $token"});

      if(response.statusCode == 200){
        final List<dynamic> data = json.decode(response.body)['data'];
        return data.map((item) => Enrollment.fromJson(item)).toList();
      }else{
        throw Exception(json.decode(response.body));
      }
    }catch(e){
      throw Exception(e);
    }
  }

  Future<File> studentDownloadLesson(String fileContent)async{
    try{
      final response = await http.get(Uri.parse("http://192.168.1.92:8000/file/$fileContent"));
      if(response.statusCode == 200){
        final directory = await getTemporaryDirectory();
        final file = File("${directory.path}$fileContent");
        await file.writeAsBytes(response.bodyBytes);
        return file;
      }else{
        throw Exception(json.decode(response.body));
      }
    }catch(e){
      throw Exception(e);
    }
  }

  //ALL ROLE
  Future<List<User>> getChatUser()async{
    final key = await SharedPreferences.getInstance();
    final token = key.getString("token");

    try{
      final response = await http.get(Uri.parse("$baseUrl/chat/user"),
      headers: {"Authorization": "Bearer $token"});

      if(response.statusCode == 200){
        final List<dynamic> data = json.decode(response.body)['data'];
        return data.map((item) => User.fromJson(item)).toList();
      }else{
        throw Exception(json.decode(response.body));
      }
    }catch(e){
      throw Exception(e);
    }
  }

  Future<List<Chat>> getAllMessage(int receiverID)async{
    final key = await SharedPreferences.getInstance();
    final token = key.getString("token");

    try{
      final response = await http.get(Uri.parse("$baseUrl/chat/room?receiver_id=$receiverID"),
      headers: {"Authorization": "Bearer $token"});

      if(response.statusCode == 200){
        final List<dynamic> data = json.decode(response.body)['data'];
        return data.map((item) => Chat.fromJson(item)).toList();
      }else{
        throw Exception(json.decode(response.body));
      }
    }catch(e){
      throw Exception(e);
    }
  }

  Future<Map<String, dynamic>> sendMessage(int receiverID, String message, XFile? gambar)async{
    final key = await SharedPreferences.getInstance();
    final token = key.getString("token");

    try{
      final request = http.MultipartRequest("POST", Uri.parse("$baseUrl/chat/message"));
      request.headers.addAll({"Authorization": "Bearer $token"});
      request.fields['receiver_id'] = receiverID.toString();
      request.fields['message'] = message;
      if(gambar != null){
        request.files.add(await http.MultipartFile.fromPath("gambar", gambar.path));
      }

      final response = await request.send();
      final responseData = await http.Response.fromStream(response);
      if(response.statusCode == 200){
        return json.decode(responseData.body);
      }else{
        return{
          "success": false,
          "message": json.decode(responseData.body)
        };
      }
    }catch(e){
      return{
        "success": false,
        "message": e
      };
    }
  }

  Future<Map<String, dynamic>> updateUser(User user, XFile? profile)async{
    final key = await SharedPreferences.getInstance();
    final token = key.getString("token");

    try{
      final request = http.MultipartRequest("POST", Uri.parse("$baseUrl/profile"));
      request.headers.addAll({"Authorization": "Bearer $token"});
      request.fields['name'] = user.name;
      request.fields['email'] = user.email;
      request.fields['bio'] = user.bio ?? "";
      if(profile != null){
        request.files.add(await http.MultipartFile.fromPath("profile", profile.path));
      }

      final response = await request.send();
      final responseData = await http.Response.fromStream(response);
      if(response.statusCode == 200){
        return json.decode(responseData.body);
      }else{
        return{
          "success": false,
          "message": json.decode(responseData.body)
        };
      }
    }catch(e){
      return{
        "success": false,
        "message": e
      };
    }
  }
}
