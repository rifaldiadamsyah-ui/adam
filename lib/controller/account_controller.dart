import 'dart:convert';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:ambapenat/model/user_model.dart';

class AccountController extends GetxController {
  final tmp = GetStorage();

  var token = ''.obs;
  final isLoading = false.obs;
  final user = Rxn<UserModel>();

  // Ganti 127.0.0.1 dengan 10.0.2.2 jika dijalankan di Emulator Android
  final String baseUrl = 'http://127.0.0.1:8000/api';

  @override
  void onInit() {
    super.onInit();
    token.value = tmp.read('token') ?? '';
    fetchUser();
  }

  Future<void> fetchUser() async {
    if (isLoading.value) return;
    isLoading.value = true;

    try {
      final response = await http.get(
        Uri.parse('$baseUrl/user'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer ${token.value}',
        },
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);
        final parsed = UserModel.fromJson(responseBody);
        user.value = parsed;

        tmp.write('name', parsed.name);
        tmp.write('email', parsed.email);
      } else {
        Get.snackbar(
          'Gagal',
          'Gagal memuat profil user (${response.statusCode})',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Terjadi kesalahan jaringan: $e',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    try {
      await http.post(
        Uri.parse('$baseUrl/logout'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer ${token.value}',
        },
      );
    } catch (_) {
      // Tetap lanjut menghapus sesi lokal meskipun offline
    } finally {
      tmp.erase();
      Get.offAllNamed('/login');
    }
  }
}