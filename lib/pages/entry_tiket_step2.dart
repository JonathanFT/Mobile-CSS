// lib/pages/entry_tiket_step2.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobile_css2/components/button.dart';
import 'package:mobile_css2/components/dropdown.dart';
import 'package:mobile_css2/components/inputField.dart';
import 'package:mobile_css2/components/sidebar.dart';
import 'package:mobile_css2/components/topBar.dart';
import 'package:mobile_css2/controllers/ticket_controller.dart';

class EntryTiketStep2 extends StatefulWidget {
  const EntryTiketStep2({super.key});

  @override
  State<EntryTiketStep2> createState() => _EntryTiketStep2State();
}

class _EntryTiketStep2State extends State<EntryTiketStep2> {
  final _formKey = GlobalKey<FormState>();

  // Dapatkan instance TicketController
  final TicketController _ticketController = Get.find<TicketController>();

  // Controller untuk input field
  final TextEditingController _aplikasiController = TextEditingController();
  final TextEditingController _cabangController = TextEditingController();
  final TextEditingController _jenisAplikasiController = TextEditingController();

  final List<String> aplikasiOptions = [
    'DWH-MIS',
    'OLIBS724 Syariah',
    'Regulatory Report',
    'Surrounding',
    'Switching',
  ];

  final List<String> cabangOptions = [
    'Autoreport',
    'Batchproses',
    'Gateway',
    'OLIBSBE Syariah',
    'OLIBSFE Syariah',
    'Security',
  ];

  @override
  void initState() {
    super.initState();
    // Isi controller dengan data yang sudah ada dari TicketController
    _aplikasiController.text = _ticketController.aplikasi.value;
    _cabangController.text = _ticketController.cabang.value;
    _jenisAplikasiController.text = _ticketController.jenisaplikasi.value;
  }

  @override
  void dispose() {
    _aplikasiController.dispose();
    _cabangController.dispose();
    _jenisAplikasiController.dispose();
    super.dispose();
  }

  void _navigateToNextStep() {
    if (_formKey.currentState!.validate()) {
      // Simpan data ke TicketController
      _ticketController.aplikasi.value = _aplikasiController.text;
      _ticketController.cabang.value = _cabangController.text;
      _ticketController.jenisaplikasi.value = _jenisAplikasiController.text;
      
      // Navigasi ke langkah 3
      Get.toNamed('/entrytiket3');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const Topbar(),
      drawer: const Sidebar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Create Ticket",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24),

              _buildStepper(2), // Stepper untuk langkah 2
              const SizedBox(height: 24),
              const SizedBox(height: 24),

              CustomDropdownField(
                label: 'Aplikasi',
                hintText: 'Pilih Aplikasi',
                options: aplikasiOptions,
                onChanged: (String? newValue) {
                  _aplikasiController.text = newValue ?? '';
                },
                validator: (value) => value == null || value.isEmpty ? 'Aplikasi tidak boleh kosong' : null,
              ),
              CustomDropdownField(
                label: 'Cabang',
                hintText: 'Pilih Cabang',
                options: cabangOptions,
                onChanged: (String? newValue) {
                  _cabangController.text = newValue ?? '';
                },
                validator: (value) => value == null || value.isEmpty ? 'Cabang tidak boleh kosong' : null,
              ),
              CustomInputField(
                label: 'Jenis Aplikasi',
                hintText: 'Core Bank System',
                readOnly: true,
                controller: _jenisAplikasiController,
              ),
              const SizedBox(height: 32),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomNavigationButton(
                    onPressed: () => Get.back(),
                    label: 'Sebelumnya',
                    icon: Icons.arrow_back,
                    backgroundColor: Colors.grey,
                    foregroundColor: Colors.white,
                    iconOnRight: false,
                  ),
                  CustomNavigationButton(
                    onPressed: _navigateToNextStep,
                    label: 'Selanjutnya',
                    icon: Icons.arrow_forward,
                    backgroundColor: const Color.fromARGB(255, 103, 58, 183),
                    foregroundColor: Colors.white,
                    iconOnRight: true,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStepper(int currentStep) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _StepIndicator(number: 1, text: 'Pelapor', isActive: currentStep >= 1),
        _StepIndicator(number: 2, text: 'Aplikasi', isActive: currentStep >= 2),
        _StepIndicator(number: 3, text: 'Pengaduan', isActive: currentStep >= 3),
      ],
    );
  }
}

class _StepIndicator extends StatelessWidget {
  final int number;
  final String text;
  final bool isActive;

  const _StepIndicator({
    required this.number,
    required this.text,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: isActive ? const Color.fromARGB(255, 103, 58, 183) : Colors.grey[300],
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              '$number',
              style: TextStyle(
                color: isActive ? Colors.white : Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          text,
          style: TextStyle(
            color: isActive ? Colors.black : Colors.grey,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}