import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

class RegisterController extends GetxController {
  final tmp = GetStorage();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final isLoading = false.obs;

  // Ganti 127.0.0.1 dengan 10.0.2.2 jika dijalankan di Emulator Android
  final String baseUrl = 'http://127.0.0.1:8000/api';

  Future<void> register() async {
    if (isLoading.value) return;

    final name = nameController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text;

    if (name.isEmpty || email.isEmpty || password.isEmpty) {
      Get.snackbar(
        'Peringatan',
        'Semua kolom wajib diisi',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    isLoading.value = true;

    try {
      final response = await http.post(
        Uri.parse('$baseUrl/register'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: json.encode({
          'name': name,
          'email': email,
          'password': password,
          'password_confirmation': password,
        }),
      );

      final Map<String, dynamic> responseBody = json.decode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        Get.snackbar(
          'Berhasil',
          responseBody['message'] ?? 'Akun berhasil dibuat, silakan login',
          snackPosition: SnackPosition.BOTTOM,
        );

        // Bersihkan input dan kembali ke halaman login
        nameController.clear();
        emailController.clear();
        passwordController.clear();
        Get.offAllNamed('/login');
      } else {
        // Menampilkan pesan validasi dari Laravel jika ada
        String errorMessage = responseBody['message'] ?? 'Gagal mendaftar (${response.statusCode})';
        if (responseBody['errors'] != null && responseBody['errors'] is Map) {
          final firstError = (responseBody['errors'] as Map).values.first;
          if (firstError is List && firstError.isNotEmpty) {
            errorMessage = firstError.first.toString();
          }
        }

        Get.snackbar(
          'Gagal',
          errorMessage,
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

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}