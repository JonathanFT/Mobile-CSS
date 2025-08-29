import 'package:flutter/material.dart';
import 'package:mobile_css2/components/dropdown.dart';
import 'package:mobile_css2/components/inputField.dart';
import 'package:mobile_css2/components/sidebar.dart';
import 'package:mobile_css2/components/topBar.dart';
import 'package:mobile_css2/components/dateinputfield.dart';

class InquiryChangereq extends StatefulWidget {
  const InquiryChangereq({super.key});

  @override
  State<InquiryChangereq> createState() => _InquiryChangereqState();
}

class _InquiryChangereqState extends State<InquiryChangereq> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _keywordController = TextEditingController();
  final TextEditingController _typeController = TextEditingController();
  final TextEditingController _impactController = TextEditingController();
  final TextEditingController _aplikasiController = TextEditingController();
  final TextEditingController _produkController = TextEditingController();
  final TextEditingController _dariTanggalController = TextEditingController();
  final TextEditingController _sampaiTanggalController = TextEditingController();

  final List<String> typeOptions = [
    'Error',
    'Modification',
    'Others',
  ];
  final List<String> impactOptions = [
    'New Product/Services/Penambahan',
    'Operational Efficiency',
    'BI or Tax Regulation',
    'Other Modify',
  ];
  final List<String> aplikasiOptions = [
    'DWH-MIS',
    'OLIBS724 Syariah',
    'Regulatory Report',
    'Surrounding',
    'Switching',
  ];
  final List<String> produkOptions = [
    'Digital Lending',
    'FDS',
    'IFOS',
    'MPNG3',
    'OLIBS Autorekon',
    'OLIBS eForm',
  ];

  @override
  void dispose() {
    _keywordController.dispose();
    _typeController.dispose();
    _impactController.dispose();
    _aplikasiController.dispose();
    _produkController.dispose();
    super.dispose();
  }

  void _resetForm() {
    setState(() {
      _formKey.currentState?.reset();
      _keywordController.clear();
      _typeController.clear();
      _impactController.clear();
      _aplikasiController.clear();
      _produkController.clear();
    });
  }

  void _handleGenerate() {
    if (_formKey.currentState!.validate()) {
      print('Mengenerate Change Request dengan data:');
      print('Keyword: ${_keywordController.text}');
      print('Type: ${_typeController.text}');
      print('Impact: ${_impactController.text}');
      print('Aplikasi: ${_aplikasiController.text}');
      print('Produk: ${_produkController.text}');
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
                "Daftar Change Request",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),

              CustomInputField(
                label: 'Cari',
                hintText: 'Change Request ID, Request Number, Subject, Deskripsi...',
                controller: _keywordController,
              ),

              const SizedBox(height: 5),
              
              CustomDropdownField(
                label: 'Type',
                hintText: 'Pilih Type',
                options: typeOptions,
                controller: _typeController,
                onChanged: (newValue) => _typeController.text = newValue ?? '',
              ),
              const SizedBox(height: 5),

              CustomDropdownField(
                label: 'Impact',
                hintText: 'Pilih Impact',
                options: impactOptions,
                controller: _impactController,
                onChanged: (newValue) => _impactController.text = newValue ?? '',
              ),
              const SizedBox(height: 5),
              
              CustomDropdownField(
                label: 'Aplikasi',
                hintText: 'Pilih Aplikasi',
                options: aplikasiOptions,
                controller: _aplikasiController,
                onChanged: (newValue) => _aplikasiController.text = newValue ?? '',
              ),
              const SizedBox(height: 5),

              CustomDropdownField(
                label: 'Produk',
                hintText: 'Pilih Produk',
                options: produkOptions,
                controller: _produkController,
                onChanged: (newValue) => _produkController.text = newValue ?? '',
              ),
              const SizedBox(height: 10),
              
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _handleGenerate,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 178, 60, 52),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'Generate',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: _resetForm,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.red,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    side: const BorderSide(color: Colors.red),
                  ),
                  child: const Text('Reset'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Tambahkan widget _StepIndicator dan _buildStepper jika diperlukan
}