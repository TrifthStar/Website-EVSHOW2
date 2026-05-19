import 'package:flutter/material.dart';
//import '../widgets/common_widgets.dart';

class DetailAktivitasScreen extends StatelessWidget {
  final String nama;
  final String deskripsi;
  final int hargaTiket;
  final String jamBuka;
  final String jamTutup;

  const DetailAktivitasScreen({
    super.key,
    required this.nama,
    required this.deskripsi,
    required this.hargaTiket,
    required this.jamBuka,
    required this.jamTutup,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Column(
        children: [
          Stack(
            children: [
              Container(
                height: 260,
                color: const Color(0xFFE0E0E0),
                child: const Center(
                  child: Text('picture', style: TextStyle(color: Color(0xFF9E9E9E))),
                ),
              ),
              SafeArea(
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    margin: const EdgeInsets.all(16),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.8),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.arrow_back, size: 18),
                        SizedBox(width: 4),
                        Text('Kembali', style: TextStyle(fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          Expanded(
            child: Container(
              width: double.infinity,
              margin: const EdgeInsets.only(top: -20),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      nama,
                      style: const TextStyle(
                        color: Color(0xFF4A7C59),
                        fontWeight: FontWeight.bold,
                        fontSize: 22,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(deskripsi, style: const TextStyle(color: Colors.black54, fontSize: 14)),
                    const SizedBox(height: 20),
                    Text(
                      'harga tiket : ${hargaTiket.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]}.')}',
                      style: const TextStyle(fontSize: 14, color: Colors.black87),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'buka s/d tutup : $jamBuka  s/d  $jamTutup',
                      style: const TextStyle(fontSize: 14, color: Colors.black87),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
