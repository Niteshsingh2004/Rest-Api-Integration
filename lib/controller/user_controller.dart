import 'package:assignment/model/user_model.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class UserController extends GetxController {
  var isLoading = true.obs;
  var userList = <User>[].obs;

  @override
  void onInit() {
    fetchUsers();
    super.onInit();
  }

  void fetchUsers() async {
    try {
      isLoading(true); 
      var response = await http.get(
        Uri.parse('https://jsonplaceholder.typicode.com/users'),
      );

      if (response.statusCode == 200) {
        var jsonString = response.body;
        List<dynamic> jsonList = json.decode(jsonString);
        userList.value = jsonList.map((user) => User.fromJson(user)).toList();
      } else {
        Get.snackbar('Error', 'Data load nahi ho paya');
      }
    } catch (e) {
      Get.snackbar('Error', 'Internet check karein: $e');
    } finally {
      isLoading(false); 
    }
  }
}