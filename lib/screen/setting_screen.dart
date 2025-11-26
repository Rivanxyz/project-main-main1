import 'package:flutter/material.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  bool pompaMasuk = false;
  bool pompaKeluar = false;

  double batasKekeruhan = 50;
  double tinggiWadah = 10;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pengaturan Sistem"),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Kontrol Pompa",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),

            // 🔘 POMPA MASUK
            Card(
              child: ListTile(
                title: const Text("Pompa Masuk (Air Isi)"),
                trailing: Switch(
                  value: pompaMasuk,
                  onChanged: (v) {
                    setState(() => pompaMasuk = v);
                  },
                ),
              ),
            ),

            // 🔘 POMPA KELUAR
            Card(
              child: ListTile(
                title: const Text("Pompa Keluar (Keruh)"),
                trailing: Switch(
                  value: pompaKeluar,
                  onChanged: (v) {
                    setState(() => pompaKeluar = v);
                  },
                ),
              ),
            ),

            const SizedBox(height: 20),
            const Text(
              "Pengaturan Otomatis",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),

            // 🔧 Batas Kekeruhan
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Batas Kekeruhan (NTU)",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                    ),
                    Slider(
                      value: batasKekeruhan,
                      min: 0,
                      max: 100,
                      divisions: 100,
                      label: batasKekeruhan.toStringAsFixed(0),
                      onChanged: (v) {
                        setState(() => batasKekeruhan = v);
                      },
                    ),
                    Text("Batas: ${batasKekeruhan.toStringAsFixed(0)} NTU"),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 10),

            // 🏺 Tinggi Wadah
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Atur Tinggi Wadah (cm)",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                    ),
                    Slider(
                      value: tinggiWadah,
                      min: 0,
                      max: 100,
                      divisions: 100,
                      label: tinggiWadah.toStringAsFixed(0),
                      onChanged: (v) {
                        setState(() => tinggiWadah = v);
                      },
                    ),
                    Text("${tinggiWadah.toStringAsFixed(0)} cm"),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
