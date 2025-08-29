import 'package:flutter/material.dart';
import 'package:mobile_css2/components/dateinputfield.dart';
import 'package:mobile_css2/components/dropdown.dart';
import 'package:mobile_css2/components/inputField.dart';
import 'package:mobile_css2/components/sidebar.dart';
import 'package:mobile_css2/components/topBar.dart';

class InquiryTiket extends StatefulWidget {
  const InquiryTiket({super.key});

  @override
  State<InquiryTiket> createState() => _InquiryTiketState();
}

class _InquiryTiketState extends State<InquiryTiket> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nomorReferensiController =
      TextEditingController();
  final TextEditingController _nomorTicketController = TextEditingController();
  final TextEditingController _aplikasiController = TextEditingController();
  final TextEditingController _cabangController = TextEditingController();
  final TextEditingController _statusController = TextEditingController();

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
  final List<String> statusOptions = [
    'Open',
    'In Progress',
    'Close',
    'Pending',
  ];

  @override
  void dispose() {
    _nomorReferensiController.dispose();
    _nomorTicketController.dispose();
    _aplikasiController.dispose();
    _cabangController.dispose();
    _statusController.dispose();
    super.dispose();
  }

  void _resetForm() {
    setState(() {
      _formKey.currentState?.reset();
      _nomorReferensiController.clear();
      _nomorTicketController.clear();
      _aplikasiController.clear();
      _cabangController.clear();
      _statusController.clear();
    });
  }

  void _handleSearch() {
    if (_formKey.currentState!.validate()) {
      print('Mencari Tiket dengan data:');
      print('Nomor Referensi: ${_nomorReferensiController.text}');
      print('Nomor Ticket: ${_nomorTicketController.text}');
      print('Aplikasi: ${_aplikasiController.text}');
      print('Cabang: ${_cabangController.text}');
      print('Status: ${_statusController.text}');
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Daftar Tiket",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),

            // Input Field Keyword (Lebar Penuh)
            CustomInputField(label: 'Keyword', hintText: 'Masukkan Keyword'),

            const SizedBox(height: 5),

            // Input Field Tanggal (Berdampingan)
            Row(
              children: [
                Expanded(child: CustomDateInputField(label: 'Dari Tanggal')),
                const SizedBox(width: 5),
                Expanded(child: CustomDateInputField(label: 'Sampai Tanggal')),
              ],
            ),

            const SizedBox(height: 5),

            // Dropdown Field (Lebar Penuh)
            CustomDropdownField(
              label: 'Tipe Tiket',
              hintText: 'Pilih Tipe Tiket',
              options: const ['Permasalahan', 'Insiden', 'Permintaan'],
            ),
            const SizedBox(height: 5),

            CustomDropdownField(
              label: 'Kategori',
              hintText: 'Pilih Kategori',
              options: const ['K1 - Human Error', 'K2 - Aplikasi', 'K3 - Database', 'K4 - Network', 'K9 - Lain-lain'],
            ),
            const SizedBox(height: 5),

            CustomDropdownField(
              label: 'Aplikasi',
              hintText: 'Pilih Aplikasi',
              options: const ['DWH-MIS', 'OLIBS724 Syariah', 'Regulatory Report', 'Surrounding', 'Switching'],
            ),
            const SizedBox(height: 5),

            CustomDropdownField(
              label: 'Status Tiket',
              hintText: 'Pilih Status Tiket',
              options: const ['1 - New Issue', '2 - Escalated to Pimpinan TSI', '3 - Closed by Staff TSI', '4 - Rejected by Staff TSI', '5 - Closed by Pimpinan TSI'],
            ),
            const SizedBox(height: 10),

            // Tombol Generate (Lebar Penuh)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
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

            // Tombol Reset (Lebar Penuh)
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {},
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
    );
  }
}
