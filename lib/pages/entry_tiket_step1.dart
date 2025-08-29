// lib/pages/entry_tiket.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobile_css2/components/button.dart';
import 'package:mobile_css2/components/dropdown.dart';
import 'package:mobile_css2/components/inputField.dart';
import 'package:mobile_css2/components/sidebar.dart';
import 'package:mobile_css2/components/topBar.dart';
import 'package:mobile_css2/controllers/ticket_controller.dart';

class EntryTiket extends StatefulWidget {
  const EntryTiket({super.key});

  @override
  State<EntryTiket> createState() => _EntryTiketState();
}

class _EntryTiketState extends State<EntryTiket> {
  final _formKey = GlobalKey<FormState>();
  final TicketController _ticketController = Get.find<TicketController>();

  final TextEditingController _bankController = TextEditingController(text: 'Bank Aceh Syh');
  final TextEditingController _cabangController = TextEditingController();
  final TextEditingController _nomorReferensiController = TextEditingController();
  final TextEditingController _bagianController = TextEditingController();

  final List<String> cabangOptions = const [
    'DC Sentul',
    'Kantor Cabang Bener Meriah',
    'Kantor Cabang Mireun',
    'Kantor Cabang Blang Keujeren',
    'Kantor Cabang Blang Pidie',
  ];

  @override
  void initState() {
    super.initState();
    _cabangController.text = _ticketController.cabang.value;
    _nomorReferensiController.text = _ticketController.nomorReferensi.value;
    _bagianController.text = _ticketController.bagian.value;
  }

  @override
  void dispose() {
    _bankController.dispose();
    _cabangController.dispose();
    _nomorReferensiController.dispose();
    _bagianController.dispose();
    super.dispose();
  }

  void _navigateToNextStep() {
    if (_formKey.currentState!.validate()) {
      _ticketController.cabang.value = _cabangController.text;
      _ticketController.nomorReferensi.value = _nomorReferensiController.text;
      _ticketController.bagian.value = _bagianController.text;

      Get.toNamed('/entrytiket2');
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
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24),
              _buildStepper(1),
              const SizedBox(height: 24),
              const SizedBox(height: 24),

              CustomInputField(
                label: 'Bank',
                hintText: 'Bank Aceh Syh',
                readOnly: true,
                controller: _bankController,
              ),
              CustomDropdownField(
                label: 'Cabang',
                hintText: 'Pilih Cabang',
                options: cabangOptions,
                onChanged: (String? newValue) {
                  _cabangController.text = newValue ?? '';
                },
                // Perbaikan validator
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Cabang tidak boleh kosong';
                  }
                  return null;
                },
              ),
              CustomInputField(
                label: 'Nomor Referensi',
                hintText: 'Nomor Referensi',
                controller: _nomorReferensiController,
                // Perbaikan validator
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Nomor Referensi tidak boleh kosong';
                  }
                  return null;
                },
              ),
              CustomInputField(
                label: 'Bagian',
                hintText: 'Bagian',
                controller: _bagianController,
                // Perbaikan validator
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Bagian tidak boleh kosong';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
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
    // ... (kode _buildStepper tidak berubah)
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _StepIndicator(number: 1, text: 'Pelapor', isActive: currentStep == 1),
        _StepIndicator(number: 2, text: 'Aplikasi', isActive: currentStep == 2),
        _StepIndicator(number: 3, text: 'Pengaduan', isActive: currentStep == 3),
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