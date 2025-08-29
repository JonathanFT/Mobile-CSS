import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:mobile_css2/pages/auth_service.dart';

class AuthController extends GetxController {
  // Buat instance dari AuthService
  final AuthService _authService = AuthService();

  Future<void> login({required String email, required String password}) async {
    // 1. Tampilkan dialog loading saat proses login berlangsung
    Get.dialog(
      const Center(
        child: CircularProgressIndicator(),
      ),
      barrierDismissible: false,
    );

    // 2. Lakukan panggilan API ke backend dummy
    final response = await _authService.login(email, password);

    // 3. Tutup dialog loading setelah mendapatkan respons
    Get.back();

    if (response != null) {
      // Jika respons tidak null, artinya login berhasil
      // Anda bisa memproses data user atau token di sini jika diperlukan
      print('Login berhasil! Data dari server: $response');

      // Tampilkan pesan sukses
      Get.snackbar(
        'Login Sukses',
        'Selamat datang kembali!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );

      // Catatan: Navigasi ke halaman 'Beranda' akan tetap ditangani di file `Login.dart` setelah pemanggilan ini.
      
    } else {
      // Jika respons null, artinya login gagal
      Get.snackbar(
        'Login Gagal',
        'Email atau password salah. Silakan coba lagi.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }
}