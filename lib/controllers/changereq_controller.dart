// lib/controllers/changereq_controller.dart

import 'package:get/get.dart';

class ChangereqController extends GetxController {
  // Observables untuk data pelapor (langkah 1)
  RxString namaBank = ''.obs;
  RxString pic = ''.obs;
  RxString produkModule = ''.obs;
  RxString customerRequestNo = ''.obs;
  RxString date = ''.obs;
  RxString version = ''.obs;

  // Observables untuk data dari langkah kedua (akan ditambahkan nanti)
  RxString subject = ''.obs;
  RxString type = ''.obs;
  RxString impact = ''.obs;
  RxString deskripsi = ''.obs;
  RxString supportInfo = ''.obs;
  RxString keterangan = ''.obs;
  
  // Variabel untuk mengelola state Stepper
  RxInt currentStep = 1.obs;
}