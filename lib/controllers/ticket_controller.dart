// lib/controllers/ticket_controller.dart

import 'package:get/get.dart';

class TicketController extends GetxController {
  // Observables untuk data pelapor
  RxString bank = ''.obs;
  RxString cabang = ''.obs;
  RxString nomorReferensi = ''.obs;
  RxString bagian = ''.obs;

  // Observables untuk data aplikasi (akan ditambahkan di langkah 2)
  RxString aplikasi = ''.obs;
  RxString produk = ''.obs;
  RxString jenisaplikasi = ''.obs;

  // Observables untuk data pengaduan (akan ditambahkan di langkah 3)
  RxString subject = ''.obs;
  RxString deskripsi = ''.obs;

  // Variabel untuk mengelola state Stepper
  RxInt currentStep = 1.obs;

  // Method untuk navigasi ke langkah berikutnya
  void nextStep() {
    // Navigasi ke rute yang sesuai
    if (currentStep.value == 1) {
      Get.toNamed('/entrytiket2');
    } else if (currentStep.value == 2) {
      Get.toNamed('/entrytiket3');
    }
  }

  // Method untuk kembali ke langkah sebelumnya
  void previousStep() {
    if (currentStep.value > 1) {
      Get.back();
    }
  }
}