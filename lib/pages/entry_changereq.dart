import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobile_css2/components/button.dart';
import 'package:mobile_css2/components/inputField.dart';
import 'package:mobile_css2/components/sidebar.dart';
import 'package:mobile_css2/components/topBar.dart';
import 'package:mobile_css2/controllers/changereq_controller.dart';
import 'package:mobile_css2/pages/entry_changereq2.dart';

class EntryChangereq extends StatefulWidget {
  const EntryChangereq({super.key});

  @override
  State<EntryChangereq> createState() => _EntryChangereqState();
}

class _EntryChangereqState extends State<EntryChangereq> {
  final _formKey = GlobalKey<FormState>();
  final ChangereqController _crController = Get.find<ChangereqController>();

  final TextEditingController _namaBankController = TextEditingController(text: 'Bank Aceh Syh');
  final TextEditingController _picController = TextEditingController();
  final TextEditingController _produkModuleController = TextEditingController();
  final TextEditingController _customerRequestNoController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _versionController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Inisialisasi controller dengan data yang sudah ada jika ada
    _picController.text = _crController.pic.value;
    _produkModuleController.text = _crController.produkModule.value;
    _customerRequestNoController.text = _crController.customerRequestNo.value;
    _dateController.text = _crController.date.value;
    _versionController.text = _crController.version.value;
  }

  @override
  void dispose() {
    _namaBankController.dispose();
    _picController.dispose();
    _produkModuleController.dispose();
    _customerRequestNoController.dispose();
    _dateController.dispose();
    _versionController.dispose();
    super.dispose();
  }

  void _navigateToNextStep() {
    if (_formKey.currentState!.validate()) {
      // Simpan data ke controller
      _crController.pic.value = _picController.text;
      _crController.produkModule.value = _produkModuleController.text;
      _crController.customerRequestNo.value = _customerRequestNoController.text;
      _crController.date.value = _dateController.text;
      _crController.version.value = _versionController.text;

      // Navigasi ke halaman berikutnya
      Get.toNamed('/entrycr2');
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
                "Create Change Request",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24),
              _buildStepper(1),
              const SizedBox(height: 24),

              CustomInputField(
                label: 'Nama Bank',
                hintText: 'Bank Aceh Syh',
                readOnly: true,
                controller: _namaBankController,
              ),

              CustomInputField(
                label: 'PIC/Contact Person',
                hintText: 'PIC/Contact Person',
                controller: _picController,
                validator: (value) => value == null || value.isEmpty ? 'PIC tidak boleh kosong' : null,
              ),
              
              CustomInputField(
                label: 'Produk/Module',
                hintText: 'Pilih Produk',
                controller: _produkModuleController,
                validator: (value) => value == null || value.isEmpty ? 'Produk tidak boleh kosong' : null,
              ),

              CustomInputField(
                label: 'Customer Request No.',
                hintText: 'Customer Request No.',
                controller: _customerRequestNoController,
                validator: (value) => value == null || value.isEmpty ? 'Customer Request No. tidak boleh kosong' : null,
              ),

              CustomInputField(
                label: 'Date',
                hintText: 'Date',
                controller: _dateController,
                validator: (value) => value == null || value.isEmpty ? 'Tanggal tidak boleh kosong' : null,
              ),
              
              CustomInputField(
                label: 'Version',
                hintText: 'Version',
                controller: _versionController,
                validator: (value) => value == null || value.isEmpty ? 'Version tidak boleh kosong' : null,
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
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _StepIndicator(number: 1, text: 'Pelapor', isActive: currentStep >= 1),
        _StepIndicator(number: 2, text: 'Pengaduan', isActive: currentStep >= 2),
        _StepIndicator(number: 3, text: 'Rincian', isActive: currentStep >= 3),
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