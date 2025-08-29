import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Sidebar extends StatefulWidget {
  const Sidebar({super.key});

  @override
  State<Sidebar> createState() => _SidebarState();
}

class _SidebarState extends State<Sidebar> {
  bool _isEntryExpanded = false;
  bool _isInquiryExpanded = false;
  bool _isTindakLanjutExpanded = false;
  bool _isLaporanExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color.fromARGB(255, 239, 239, 239),
      child: ListView(
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(16.0, 50.0, 16.0, 16.0),
            color: const Color.fromARGB(255, 239, 239, 239),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Cari...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.0),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: const Color.fromARGB(255, 255, 255, 255),
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
              ),
              onSubmitted: (value) {
                print("Mencari: $value");
              },
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home, size: 30),
            title: const Text("Beranda", style: TextStyle(fontSize: 18)),
            onTap: () {
              // Menutup drawer dan navigasi ke halaman beranda
              Get.back();
              Get.toNamed('/beranda');
            },
          ),
          Theme(
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              leading: const Icon(Icons.note_add_outlined, size: 30),
              title: const Text("Entry", style: TextStyle(fontSize: 18)),
              trailing: Icon(
                _isEntryExpanded
                    ? Icons.keyboard_arrow_down
                    : Icons.keyboard_arrow_right,
                size: 30,
              ),
              onExpansionChanged: (isExpanded) {
                setState(() {
                  _isEntryExpanded = isExpanded;
                });
              },
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.only(left: 30.0),
                  child: ListTile(
                    leading: const Icon(Icons.circle_outlined, size: 20),
                    title: const Text("Tiket", style: TextStyle(fontSize: 18)),
                    onTap: () {
                      Get.back();
                      Get.toNamed('/entrytiket');
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 30.0),
                  child: ListTile(
                    leading: const Icon(Icons.circle_outlined, size: 20),
                    title: const Text(
                      "Change Request",
                      style: TextStyle(fontSize: 18),
                    ),
                    onTap: () {
                      Get.back();
                      Get.toNamed('/entrycr');
                    },
                  ),
                ),
              ],
            ),
          ),
          Theme(
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              leading: const Icon(Icons.question_answer, size: 30),
              title: const Text("Inquiry", style: TextStyle(fontSize: 18)),
              trailing: Icon(
                _isInquiryExpanded
                    ? Icons.keyboard_arrow_down
                    : Icons.keyboard_arrow_right,
                size: 30,
              ),
              onExpansionChanged: (isExpanded) {
                setState(() {
                  _isInquiryExpanded = isExpanded;
                });
              },
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.only(left: 30.0),
                  child: ListTile(
                    leading: const Icon(Icons.circle_outlined, size: 20),
                    title: const Text("Tiket", style: TextStyle(fontSize: 18)),
                    onTap: () {
                      Get.back();
                      Get.toNamed('/inquirytiket');
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 30.0),
                  child: ListTile(
                    leading: const Icon(Icons.circle_outlined, size: 20),
                    title: const Text(
                      "Change Request",
                      style: TextStyle(fontSize: 18),
                    ),
                    onTap: () {
                      Get.back();
                      Get.toNamed('/inquirycr');
                    },
                  ),
                ),
              ],
            ),
          ),
          Theme(
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              leading: const Icon(Icons.add_task, size: 30),
              title: const Text(
                "Tindak Lanjut",
                style: TextStyle(fontSize: 18),
              ),
              trailing: Icon(
                _isTindakLanjutExpanded
                    ? Icons.keyboard_arrow_down
                    : Icons.keyboard_arrow_right,
                size: 30,
              ),
              onExpansionChanged: (isExpanded) {
                setState(() {
                  _isTindakLanjutExpanded = isExpanded;
                });
              },
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.only(left: 30.0),
                  child: ListTile(
                    leading: const Icon(Icons.circle_outlined, size: 20),
                    title: const Text("Tiket", style: TextStyle(fontSize: 18)),
                    onTap: () {
                      Get.back();
                      Get.toNamed('/tindaklanjuttiket');
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 30.0),
                  child: ListTile(
                    leading: const Icon(Icons.circle_outlined, size: 20),
                    title: const Text(
                      "Change Request",
                      style: TextStyle(fontSize: 18),
                    ),
                    onTap: () {
                      Get.back();
                      Get.toNamed('/tindaklanjutcr');
                    },
                  ),
                ),
              ],
            ),
          ),
          Theme(
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              leading: const Icon(Icons.addchart, size: 30),
              title: const Text("Laporan", style: TextStyle(fontSize: 18)),
              trailing: Icon(
                _isLaporanExpanded
                    ? Icons.keyboard_arrow_down
                    : Icons.keyboard_arrow_right,
                size: 30,
              ),
              onExpansionChanged: (isExpanded) {
                setState(() {
                  _isLaporanExpanded = isExpanded;
                });
              },
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.only(left: 30.0),
                  child: ListTile(
                    leading: const Icon(Icons.circle_outlined, size: 20),
                    title: const Text(
                      "Laporan Log",
                      style: TextStyle(fontSize: 18),
                    ),
                    onTap: () {
                      Get.back();
                      Get.toNamed('/laporanlog');
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 30.0),
                  child: ListTile(
                    leading: const Icon(Icons.circle_outlined, size: 20),
                    title: const Text(
                      "Laporan Lengkap",
                      style: TextStyle(fontSize: 18),
                    ),
                    onTap: () {
                      Get.back();
                      Get.toNamed('/laporanlengkap');
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
