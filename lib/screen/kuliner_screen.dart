import 'package:evshow/models/models.dart';
import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import '../data/dummy_data.dart';
import '../widgets/common_widgets.dart';
import 'detail_kuliner_screen.dart';

class KulinerScreen extends StatelessWidget {
  const KulinerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dekatLokasi = dummyKuliner.where((k) => !k.isKulinerBogor).toList();

    final kulinerBogor = dummyKuliner.where((k) => k.isKulinerBogor).toList();

    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Center(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Text(
                'KULINERAN',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  letterSpacing: 1,
                ),
              ),
            ),
          ),

          // DEKAT LOKASI
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              'Dekat Lokasi Wisata',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),

          SizedBox(
            height: 240,
            child: ScrollConfiguration(
              behavior: ScrollConfiguration.of(context).copyWith(
                dragDevices: {PointerDeviceKind.touch, PointerDeviceKind.mouse},
              ),

              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),

                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: dekatLokasi.map((k) {
                    return GestureDetector(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailKulinerScreen(kuliner: k),
                        ),
                      ),

                      child: Container(
                        width: 160,
                        margin: const EdgeInsets.symmetric(horizontal: 6),
                        padding: const EdgeInsets.all(10),

                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                        ),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,

                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),

                              child: Image.asset(
                                k.image,
                                height: 100,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),

                            const SizedBox(height: 8),

                            Text(
                              k.nama,

                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                                color: Color(0xFF2D6A4F),
                              ),

                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),

                            const SizedBox(height: 4),

                            Text(
                              k.deskripsi,

                              style: const TextStyle(
                                fontSize: 11,
                                color: Colors.black54,
                              ),

                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),

                            const SizedBox(height: 4),

                            Row(
                              children: [
                                StarRating(rating: k.rating, size: 12),

                                const SizedBox(width: 4),

                                Text(
                                  '${k.jarakKm.toInt()} KM',

                                  style: const TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF2D6A4F),
                                  ),
                                ),

                                const Text(
                                  ' dari lokasi',

                                  style: TextStyle(
                                    fontSize: 10,
                                    color: Colors.black38,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),

          // KULINER BOGOR
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              'Kuliner Bogor',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),

          // GRID KULINER BOGOR
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),

            child: Column(
              children: List.generate((kulinerBogor.length / 2).ceil(), (
                rowIndex,
              ) {
                final left = rowIndex * 2;
                final right = left + 1;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),

                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Expanded(
                        child: _KulinerGridCard(kuliner: kulinerBogor[left]),
                      ),

                      const SizedBox(width: 12),

                      right < kulinerBogor.length
                          ? Expanded(
                              child: _KulinerGridCard(
                                kuliner: kulinerBogor[right],
                              ),
                            )
                          : const Expanded(child: SizedBox()),
                    ],
                  ),
                );
              }),
            ),
          ),

          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _KulinerGridCard extends StatelessWidget {
  final KulinerModel kuliner;

  const _KulinerGridCard({required this.kuliner});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,

        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),

            child: Image.asset(
              kuliner.image,
              height: 110,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            kuliner.nama,

            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 12,
              color: Color(0xFF2D6A4F),
            ),

            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),

          const SizedBox(height: 4),

          Text(
            kuliner.deskripsi,

            style: const TextStyle(fontSize: 11, color: Colors.black54),

            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),

          const SizedBox(height: 6),

          Row(
            children: [
              StarRating(rating: kuliner.rating, size: 12),

              const SizedBox(width: 4),

              Text(
                '${kuliner.jarakKm.toInt()} KM',

                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2D6A4F),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
