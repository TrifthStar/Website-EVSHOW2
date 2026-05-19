import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../models/models.dart';
//import '../widgets/common_widgets.dart';
import 'detail_materi_screen.dart';

class MateriScreen extends StatelessWidget {
  const MateriScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Center(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Text(
                'MATERI WISATA',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  letterSpacing: 1,
                ),
              ),
            ),
          ),
          ...dummyMateri.map((materi) => _MateriCard(materi: materi)),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _MateriCard extends StatelessWidget {
  final MateriModel materi;
  const _MateriCard({required this.materi});
  Color get _warna => Color(materi.warnaHex);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => DetailMateriScreen(materi: materi)),
      ),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _warna.withOpacity(0.12),
                borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: _warna,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      IconData(materi.iconCodePoint, fontFamily: materi.iconFontFamily),
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          materi.judul,
                          style: TextStyle(color: _warna, fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        Text(
                          materi.subjudul,
                          style: const TextStyle(color: Colors.black45, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.arrow_forward_ios_rounded, size: 14, color: _warna.withOpacity(0.6)),
                ],
              ),
            ),

            // Body
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: materi.infoChips.take(3).map((chip) => Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE8F5E9),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(chip, style: const TextStyle(fontSize: 11, color: Color(0xFF2D6A4F), fontWeight: FontWeight.w600)),
                    )).toList(),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    materi.deskripsiSingkat,
                    style: const TextStyle(fontSize: 13, color: Colors.black54, height: 1.5),
                  ),
                  const SizedBox(height: 14),
                  Divider(color: Colors.grey.withOpacity(0.3)),
                  const SizedBox(height: 10),
                  Text(
                    'Yang bisa ditemukan:',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: _warna),
                  ),
                  const SizedBox(height: 8),
                  ...materi.poinList.take(3).map((poin) => Padding(
                    padding: const EdgeInsets.only(bottom: 5),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('• ', style: TextStyle(color: _warna, fontSize: 14, fontWeight: FontWeight.bold)),
                        Expanded(
                          child: Text(poin, style: const TextStyle(fontSize: 13, color: Colors.black87, height: 1.4)),
                        ),
                      ],
                    ),
                  )),
                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                      decoration: BoxDecoration(color: _warna, borderRadius: BorderRadius.circular(20)),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Text('Selengkapnya', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                          SizedBox(width: 4),
                          Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 14),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
