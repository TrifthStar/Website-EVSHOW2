import 'package:flutter/material.dart';
import '../models/models.dart';
import '../widgets/common_widgets.dart';

class DetailKulinerScreen extends StatelessWidget {
  final KulinerModel kuliner;

  const DetailKulinerScreen({super.key, required this.kuliner});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(24),
                    bottomRight: Radius.circular(24),
                  ),

                  child: Image.asset(
                    kuliner.image,
                    height: 260,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),

                SafeArea(
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),

                    child: Container(
                      margin: const EdgeInsets.all(16),

                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),

                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.8),
                        borderRadius: BorderRadius.circular(20),
                      ),

                      child: const Row(
                        mainAxisSize: MainAxisSize.min,

                        children: [
                          Icon(Icons.arrow_back, size: 18),

                          SizedBox(width: 4),

                          Text(
                            'Kembali',
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

            // CONTENT
            Transform.translate(
              offset: const Offset(0, -20),

              child: Container(
                width: double.infinity,

                decoration: const BoxDecoration(
                  color: Colors.white,

                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                  ),
                ),

                child: Padding(
                  padding: const EdgeInsets.all(20),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      // TITLE
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                Text(
                                  kuliner.nama,

                                  style: const TextStyle(
                                    color: Color(0xFF2D6A4F),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 20,
                                  ),
                                ),

                                const SizedBox(height: 6),

                                StarRating(rating: kuliner.rating),
                              ],
                            ),
                          ),

                          const SizedBox(width: 8),

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,

                            children: [
                              Text(
                                '${kuliner.jarakKm.toInt()} KM',

                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF2D6A4F),
                                ),
                              ),

                              const Text(
                                'dari lokasi wisata',

                                style: TextStyle(
                                  color: Colors.black54,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),

                      const SizedBox(height: 14),

                      // DESCRIPTION
                      Text(
                        kuliner.deskripsi,

                        style: const TextStyle(
                          color: Colors.black54,
                          fontSize: 13,
                          height: 1.5,
                        ),
                      ),

                      const SizedBox(height: 24),

                      // MENU TITLE
                      const Text(
                        'Menu Tersedia',

                        style: TextStyle(
                          color: Color(0xFF2D6A4F),
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),

                      const SizedBox(height: 14),

                      ...kuliner.menuList.asMap().entries.map((entry) {
                        final isFirst = entry.key == 0;

                        return Container(
                          margin: const EdgeInsets.only(bottom: 14),

                          decoration: BoxDecoration(
                            color: const Color(0xFFF5F5F5),
                            borderRadius: BorderRadius.circular(14),
                          ),

                          child: Stack(
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.center,

                                children: [
                                  ClipRRect(
                                    borderRadius: const BorderRadius.only(
                                      topLeft: Radius.circular(14),
                                      topRight: Radius.circular(14),
                                    ),

                                    child: Image.asset(
                                      entry.value.image,
                                      height: 270,
                                      width: double.infinity,
                                      fit: BoxFit.cover,
                                    ),
                                  ),

                                  Padding(
                                    padding: const EdgeInsets.all(12),

                                    child: Column(
                                      children: [
                                        Text(
                                          entry.value.nama,

                                          textAlign: TextAlign.center,

                                          style: const TextStyle(
                                            fontSize: 15,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),

                                        const SizedBox(height: 6),

                                        Text(
                                          'Rp ${entry.value.harga}',

                                          style: const TextStyle(
                                            fontSize: 13,
                                            color: Color(0xFF2D6A4F),
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),

                              if (isFirst && kuliner.isTopSale)
                                Positioned(
                                  top: 10,
                                  right: 10,

                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 5,
                                    ),

                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(10),
                                    ),

                                    child: const Row(
                                      mainAxisSize: MainAxisSize.min,

                                      children: [
                                        Text(
                                          'Top Sale',

                                          style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),

                                        SizedBox(width: 4),

                                        Icon(
                                          Icons.star,
                                          color: Colors.amber,
                                          size: 14,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
