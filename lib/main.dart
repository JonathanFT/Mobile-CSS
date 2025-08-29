// lib/main.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobile_css2/pages/entry_changereq.dart';
import 'package:mobile_css2/pages/entry_tiket_step1.dart';
import 'package:mobile_css2/pages/entry_tiket_step2.dart';
import 'package:mobile_css2/pages/entry_tiket_step3.dart';
import 'package:mobile_css2/pages/inquiry_changereq.dart';
import 'package:mobile_css2/pages/inquiry_tiket.dart';
import 'package:mobile_css2/pages/laporan_lengkap.dart';
import 'package:mobile_css2/pages/profile.dart';
import 'package:mobile_css2/pages/tindaklanjut_changereq.dart';
import 'package:mobile_css2/pages/tindaklanjut_tiket.dart';

import 'pages/splashscreen.dart';
import 'pages/login.dart';
import 'pages/beranda.dart';
import 'pages/laporan_log.dart';

import 'controllers/auth_controller.dart';
import 'controllers/ticket_controller.dart';
import 'controllers/changereq_controller.dart'; // Impor ChangereqController

void main() {
  // Daftarkan semua controller di sini
  Get.put(AuthController());
  Get.put(TicketController());
  Get.put(ChangereqController()); // Perbaikan: Tambahkan baris ini
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mobile CSS2',
      theme: ThemeData(primarySwatch: Colors.red),
      initialRoute: '/splash',
      getPages: [
        GetPage(name: '/splash', page: () => const SplashScreen()),
        GetPage(name: '/login', page: () => const Login()),
        GetPage(name: '/beranda', page: () => const Beranda()),
        GetPage(name: '/laporanlog', page: () => const LaporanLog()),
        GetPage(name: '/laporanlengkap', page: () => const LaporanLengkap()),

        // Perbaikan: Rute utama tiket mengarah ke step 1
        GetPage(name: '/entrytiket', page: () => const EntryTiket()),
        GetPage(name: '/entrytiket2', page: () => const EntryTiketStep2()),
        GetPage(name: '/entrytiket3', page: () => const EntryTiketStep3()),
        
        GetPage(name: '/entrycr', page: () => const EntryChangereq()),
        GetPage(name: '/inquirytiket', page: () => const InquiryTiket()),
        GetPage(name: '/inquirycr', page: () => const InquiryChangereq()),
        GetPage(name: '/tindaklanjuttiket', page: () => const TindakLanjutTiket()),
        GetPage(name: '/tindaklanjutcr', page: () => const TindaklanjutChangereq()),
        GetPage(name: '/profile', page: () => const Profile()),
      ],
    );
  }
}