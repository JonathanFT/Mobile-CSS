import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobile_css2/components/button.dart';
import 'package:mobile_css2/components/dropdown.dart';
import 'package:mobile_css2/components/inputField.dart';
import 'package:mobile_css2/components/radio.dart';
import 'package:mobile_css2/components/sidebar.dart';
import 'package:mobile_css2/components/topBar.dart';
import 'package:mobile_css2/components/dateinputfield.dart';

class LaporanLog extends StatefulWidget {
  const LaporanLog({super.key});

  @override
  State<LaporanLog> createState() => _LaporanLogState();
}

enum ExportOption { toExcel, toExcelWithSLA, noExport }

class _LaporanLogState extends State<LaporanLog> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _dariTanggalController = TextEditingController();
  final TextEditingController _sampaiTanggalController = TextEditingController();
  final TextEditingController _aplikasiController = TextEditingController();
  final TextEditingController _produkController = TextEditingController();
  final TextEditingController _tipeController = TextEditingController();
  final TextEditingController _statusController = TextEditingController();
  final TextEditingController _keywordController = TextEditingController();
  
  // State untuk radio button
  ExportOption? _selectedExportOption;

  final List<String> aplikasiOptions = [
    '02 - OLIBS724 Syariah', 
    '08 - Switching',
    '09 - Surrounding',
    '10 - Regulatory Report',
    '11 - DWH-MIS',
  ];
  final List<String> produkOptions = [
    '01 - OLIBSFE Syariah',
    '02 - OLIBSBE Syariah',
    '03 - Security',
    '04 - Autoreport',
    '05 - Batchproses',
    '06 - Gateway',
  ];
  final List<String> tipeOptions = [
    'Permasalahan', 
    'Insiden', 
    'Permintaan',
  ];
  final List<String> statusOptions = [
    '1001 - In Progress Collega', 
    '1 - Regulatory Report', 
    '2 - Escalated to Pimpinan TSI',
    '3 - Closed by Staff TSI', 
    '4 - Rejected by Staff TSI', 
    '5 - Closed by Pimpinan TSI',
    '6 - Rejected by Pimpinan TSI',
  ];

  @override
  void dispose() {
    _dariTanggalController.dispose();
    _sampaiTanggalController.dispose();
    _aplikasiController.dispose();
    _produkController.dispose();
    _tipeController.dispose();
    _statusController.dispose();
    _keywordController.dispose();
    super.dispose();
  }

  void _resetForm() {
    setState(() {
      _formKey.currentState?.reset();
      _dariTanggalController.clear();
      _sampaiTanggalController.clear();
      _aplikasiController.clear();
      _produkController.clear();
      _tipeController.clear();
      _statusController.clear();
      _keywordController.clear();
      _selectedExportOption = null;
    });
  }

  void _handleGenerate() {
    if (_formKey.currentState!.validate()) {
      print('Mengenerate laporan log dengan data:');
      print('Dari Tanggal: ${_dariTanggalController.text}');
      print('Sampai Tanggal: ${_sampaiTanggalController.text}');
      print('Aplikasi: ${_aplikasiController.text}');
      print('Produk: ${_produkController.text}');
      print('Tipe: ${_tipeController.text}');
      print('Status: ${_statusController.text}');
      print('Opsi Ekspor: ${_selectedExportOption?.name}');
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
                "Laporan Log",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),
              Row(
                children: [
                  Expanded(
                    child: CustomDateInputField(
                      label: 'Dari Tanggal',
                      controller: _dariTanggalController,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: CustomDateInputField(
                      label: 'Sampai Tanggal',
                      controller: _sampaiTanggalController,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 5),
              CustomDropdownField(
                label: 'Nama Aplikasi',
                hintText: 'Pilih Aplikasi',
                options: aplikasiOptions,
                controller: _aplikasiController,
                onChanged: (newValue) => _aplikasiController.text = newValue ?? '',
                validator: (value) => value == null || value.isEmpty ? 'Pilih aplikasi' : null,
              ),

              const SizedBox(height: 5),

              CustomDropdownField(
                label: 'Nama Produk',
                hintText: 'Pilih Produk',
                options: produkOptions,
                controller: _produkController,
                onChanged: (newValue) => _produkController.text = newValue ?? '',
                validator: (value) => value == null || value.isEmpty ? 'Pilih produk' : null,
              ),

              const SizedBox(height: 5),

              CustomDropdownField(
                label: 'Tipe',
                hintText: 'Pilih Tipe',
                options: tipeOptions,
                controller: _tipeController,
                onChanged: (newValue) => _tipeController.text = newValue ?? '',
                validator: (value) => value == null || value.isEmpty ? 'Pilih tipe' : null,
              ),

              const SizedBox(height: 5),

              CustomDropdownField(
                label: 'Status',
                hintText: 'Pilih Status',
                options: statusOptions,
                controller: _statusController,
                onChanged: (newValue) => _statusController.text = newValue ?? '',
                validator: (value) => value == null || value.isEmpty ? 'Pilih status' : null,
              ),

              const SizedBox(height: 5),
              
              // Bagian radio button
              const Text(
                'Opsi Ekspor',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              CustomRadioTile<ExportOption>(
                title: 'Export To Excel',
                value: ExportOption.toExcel,
                groupValue: _selectedExportOption,
                onChanged: (value) => setState(() => _selectedExportOption = value),
              ),
              CustomRadioTile<ExportOption>(
                title: 'Export To Excel With SLA',
                value: ExportOption.toExcelWithSLA,
                groupValue: _selectedExportOption,
                onChanged: (value) => setState(() => _selectedExportOption = value),
              ),
              CustomRadioTile<ExportOption>(
                title: 'No Export',
                value: ExportOption.noExport,
                groupValue: _selectedExportOption,
                onChanged: (value) => setState(() => _selectedExportOption = value),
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
                  child: const Text('Generate', style: TextStyle(color: Colors.white)),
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
}