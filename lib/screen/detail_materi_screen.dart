import 'package:flutter/material.dart';
import '../models/models.dart';
import '../widgets/common_widgets.dart';

class DetailMateriScreen extends StatelessWidget {
  final MateriModel materi;

  const DetailMateriScreen({super.key, required this.materi});

  Color get _warnaUtama => Color(materi.warnaHex);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GreenGradientBg(
        child: Column(
          children: [
            const EvShowAppBar(),
            Expanded(
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(child: _buildTopBar(context)),

                  SliverToBoxAdapter(
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 16),
                      height: 200,

                      child: Stack(
                        children: [
                          // GAMBAR DARI ASSET
                          ClipRRect(
                            borderRadius: BorderRadius.circular(20),

                            child: Image.asset(
                              materi.image,
                              width: double.infinity,
                              height: 200,
                              fit: BoxFit.cover,
                            ),
                          ),

                          // Badge kategori
                          Positioned(
                            top: 12,
                            left: 12,

                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),

                              decoration: BoxDecoration(
                                color: _warnaUtama,
                                borderRadius: BorderRadius.circular(20),
                              ),

                              child: Text(
                                materi.subjudul,

                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SliverToBoxAdapter(child: SizedBox(height: 16)),

                  SliverToBoxAdapter(
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 16,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildCardHeader(),

                          // Info chips
                          _buildInfoChips(),

                          const Divider(height: 1, indent: 16, endIndent: 16),

                          _buildSection(
                            icon: Icons.description_rounded,
                            judul: 'Tentang',
                            child: Text(
                              materi.deskripsiLengkap,
                              style: const TextStyle(
                                fontSize: 13,
                                color: Colors.black54,
                                height: 1.6,
                              ),
                            ),
                          ),

                          const Divider(height: 1, indent: 16, endIndent: 16),

                          // Poin-poin highlight
                          _buildSection(
                            icon: Icons.checklist_rounded,
                            judul: 'Yang Bisa Ditemukan',
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: materi.poinList
                                  .map((poin) => _buildBulletItem(poin))
                                  .toList(),
                            ),
                          ),

                          const Divider(height: 1, indent: 16, endIndent: 16),

                          // Seksi-seksi detail
                          _buildSection(
                            icon: Icons.article_rounded,
                            judul: 'Informasi Lengkap',
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: materi.seksiList
                                  .map((s) => _buildSeksiItem(s))
                                  .toList(),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SliverToBoxAdapter(child: SizedBox(height: 32)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Top bar dengan tombol back & judul ───────────────────────────────────
  Widget _buildTopBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.25),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.arrow_back_ios_new_rounded,
                color: Colors.white,
                size: 18,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              materi.judul.toUpperCase(),
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
                letterSpacing: 0.8,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  // ── Header dalam white card ───────────────────────────────────────────────
  Widget _buildCardHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: _warnaUtama.withOpacity(0.08),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: _warnaUtama,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              IconData(materi.iconCodePoint, fontFamily: materi.iconFontFamily),
              color: Colors.white,
              size: 26,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  materi.judul,
                  style: TextStyle(
                    color: _warnaUtama,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  materi.subjudul,
                  style: const TextStyle(color: Colors.black45, fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Info chips ────────────────────────────────────────────────────────────
  Widget _buildInfoChips() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: materi.infoChips
            .map(
              (chip) => Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: _warnaUtama.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: _warnaUtama.withOpacity(0.3),
                    width: 1,
                  ),
                ),
                child: Text(
                  chip,
                  style: TextStyle(
                    fontSize: 12,
                    color: _warnaUtama,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }

  // ── Section wrapper ───────────────────────────────────────────────────────
  Widget _buildSection({
    required IconData icon,
    required String judul,
    required Widget child,
  }) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: _warnaUtama),
              const SizedBox(width: 8),
              Text(
                judul,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: _warnaUtama,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  // ── Bullet item ───────────────────────────────────────────────────────────
  Widget _buildBulletItem(String teks) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 6),
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: _warnaUtama,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              teks,
              style: const TextStyle(
                fontSize: 13,
                color: Colors.black87,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Seksi accordion-style ─────────────────────────────────────────────────
  Widget _buildSeksiItem(MateriSeksi seksi) {
    return _SeksiExpand(seksi: seksi, warnaUtama: _warnaUtama);
  }
}

// ── Expandable seksi item ─────────────────────────────────────────────────────
class _SeksiExpand extends StatefulWidget {
  final MateriSeksi seksi;
  final Color warnaUtama;

  const _SeksiExpand({required this.seksi, required this.warnaUtama});

  @override
  State<_SeksiExpand> createState() => _SeksiExpandState();
}

class _SeksiExpandState extends State<_SeksiExpand>
    with SingleTickerProviderStateMixin {
  bool _terbuka = false;
  late AnimationController _ctrl;
  late Animation<double> _rotasi;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    );
    _rotasi = Tween<double>(
      begin: 0,
      end: 0.5,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() => _terbuka = !_terbuka);
    _terbuka ? _ctrl.forward() : _ctrl.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: widget.warnaUtama.withOpacity(0.05),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: widget.warnaUtama.withOpacity(0.2), width: 1),
      ),
      child: Column(
        children: [
          // Header tombol
          GestureDetector(
            onTap: _toggle,
            behavior: HitTestBehavior.opaque,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.seksi.judul,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                        color: widget.warnaUtama,
                      ),
                    ),
                  ),
                  RotationTransition(
                    turns: _rotasi,
                    child: Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: widget.warnaUtama,
                      size: 22,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Isi yang bisa collapse
          AnimatedCrossFade(
            firstChild: const SizedBox.shrink(),
            secondChild: Padding(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
              child: Text(
                widget.seksi.isi,
                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.black54,
                  height: 1.6,
                ),
              ),
            ),
            crossFadeState: _terbuka
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 250),
          ),
        ],
      ),
    );
  }
}
