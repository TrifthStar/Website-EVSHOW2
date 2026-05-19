import 'package:flutter/material.dart';
import 'review_store.dart';

class ReviewPage extends StatefulWidget {
  const ReviewPage({super.key});

  @override
  State<ReviewPage> createState() => _ReviewPageState();
}

class _ReviewPageState extends State<ReviewPage> {
  final TextEditingController _textCtrl = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  ReviewSentiment _selectedSentiment = ReviewSentiment.puas;
  bool _sending = false;

  ReviewSentiment? _filter;

  @override
  void dispose() {
    _textCtrl.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final text = _textCtrl.text.trim();
    if (text.isEmpty) {
      _focusNode.requestFocus();
      return;
    }

    setState(() => _sending = true);
    await Future.delayed(const Duration(milliseconds: 600)); // sim network

    ReviewStore.instance.add(
      Review(
        username: 'anonymous${DateTime.now().millisecondsSinceEpoch % 10000}',
        message: text,
        sentiment: _selectedSentiment,
        createdAt: DateTime.now(),
      ),
    );

    _textCtrl.clear();
    FocusScope.of(context).unfocus();
    setState(() => _sending = false);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: const Color(0xFF1D7A3A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        content: const Row(
          children: [
            Icon(Icons.check_circle_rounded, color: Colors.white, size: 18),
            SizedBox(width: 8),
            Text(
              'Kesan kamu berhasil dikirim!',
              style: TextStyle(color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: const Color(0xFF49C878),
        body: Column(
          children: [
            SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.maybePop(context),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.25),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.arrow_back_rounded,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    const Text(
                      'RATING PENGUNJUNG',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        fontSize: 15,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  _FilterChip(
                    label: 'PUAS',
                    active: _filter == ReviewSentiment.puas,
                    onTap: () => setState(
                      () => _filter = _filter == ReviewSentiment.puas
                          ? null
                          : ReviewSentiment.puas,
                    ),
                  ),
                  const SizedBox(width: 10),
                  _FilterChip(
                    label: 'BIASA',
                    active: _filter == ReviewSentiment.biasa,
                    onTap: () => setState(
                      () => _filter = _filter == ReviewSentiment.biasa
                          ? null
                          : ReviewSentiment.biasa,
                    ),
                  ),
                  const SizedBox(width: 10),
                  _FilterChip(
                    label: 'KURANG',
                    active: _filter == ReviewSentiment.kurang,
                    onTap: () => setState(
                      () => _filter = _filter == ReviewSentiment.kurang
                          ? null
                          : ReviewSentiment.kurang,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            Expanded(
              child: ValueListenableBuilder<List<Review>>(
                valueListenable: ReviewStore.instance.reviews,
                builder: (_, reviews, __) {
                  final filtered = _filter == null
                      ? reviews
                      : reviews.where((r) => r.sentiment == _filter).toList();

                  if (filtered.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.chat_bubble_outline_rounded,
                            size: 48,
                            color: Colors.white.withOpacity(0.5),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Belum ada ulasan',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.7),
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  return ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                    itemCount: filtered.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (_, i) => _ReviewTile(review: filtered[i]),
                  );
                },
              ),
            ),

            // ── Input Bar ──
            _InputBar(
              controller: _textCtrl,
              focusNode: _focusNode,
              selectedSentiment: _selectedSentiment,
              onSentimentChanged: (s) => setState(() => _selectedSentiment = s),
              onSubmit: _submit,
              sending: _sending,
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        decoration: BoxDecoration(
          color: active ? Colors.white : Colors.white.withOpacity(0.25),
          borderRadius: BorderRadius.circular(50),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: active ? const Color(0xFF1D7A3A) : Colors.white,
            fontWeight: FontWeight.w800,
            fontSize: 12,
            letterSpacing: 0.8,
          ),
        ),
      ),
    );
  }
}

class _ReviewTile extends StatelessWidget {
  final Review review;

  const _ReviewTile({required this.review});

  Color get _sentimentColor {
    switch (review.sentiment) {
      case ReviewSentiment.puas:
        return const Color(0xFF2E9E50);
      case ReviewSentiment.biasa:
        return const Color(0xFFE09A2A);
      case ReviewSentiment.kurang:
        return const Color(0xFFE05252);
    }
  }

  String get _sentimentLabel {
    switch (review.sentiment) {
      case ReviewSentiment.puas:
        return 'Puas';
      case ReviewSentiment.biasa:
        return 'Biasa';
      case ReviewSentiment.kurang:
        return 'Kurang';
    }
  }

  String get _sentimentEmoji {
    switch (review.sentiment) {
      case ReviewSentiment.puas:
        return '😊';
      case ReviewSentiment.biasa:
        return '😐';
      case ReviewSentiment.kurang:
        return '😕';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Avatar
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: const Color(0xFFE8E8E8),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                review.username[0].toUpperCase(),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF666666),
                  fontSize: 18,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        review.username,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                          color: Color(0xFF1A1A1A),
                        ),
                      ),
                    ),
                    // Sentiment badge
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: _sentimentColor.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _sentimentEmoji,
                            style: const TextStyle(fontSize: 10),
                          ),
                          const SizedBox(width: 3),
                          Text(
                            _sentimentLabel,
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: _sentimentColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                Text(
                  review.message,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF555555),
                    height: 1.45,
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

class _InputBar extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final ReviewSentiment selectedSentiment;
  final void Function(ReviewSentiment) onSentimentChanged;
  final VoidCallback onSubmit;
  final bool sending;

  const _InputBar({
    required this.controller,
    required this.focusNode,
    required this.selectedSentiment,
    required this.onSentimentChanged,
    required this.onSubmit,
    required this.sending,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.10),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 6),
              child: Row(
                children: ReviewSentiment.values.map((s) {
                  final active = selectedSentiment == s;
                  final labels = {
                    ReviewSentiment.puas: 'puas',
                    ReviewSentiment.biasa: 'biasa',
                    ReviewSentiment.kurang: 'kurang',
                  };
                  return GestureDetector(
                    onTap: () => onSentimentChanged(s),
                    child: Padding(
                      padding: const EdgeInsets.only(right: 20),
                      child: Row(
                        children: [
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            width: 14,
                            height: 14,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: active
                                  ? const Color(0xFF2E9E50)
                                  : const Color(0xFFDDDDDD),
                              border: Border.all(
                                color: active
                                    ? const Color(0xFF2E9E50)
                                    : const Color(0xFFBBBBBB),
                                width: 1.5,
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            labels[s]!,
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: active
                                  ? FontWeight.w700
                                  : FontWeight.w400,
                              color: active
                                  ? const Color(0xFF1D7A3A)
                                  : const Color(0xFF888888),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFF4F4F4),
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: controller,
                        focusNode: focusNode,
                        maxLines: 1,
                        style: const TextStyle(
                          fontSize: 13.5,
                          color: Color(0xFF333333),
                        ),
                        decoration: const InputDecoration(
                          hintText: 'TULIS KESAN MU TENTANG WISATA INI',
                          hintStyle: TextStyle(
                            fontSize: 12,
                            color: Color(0xFFAAAAAA),
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.3,
                          ),
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding: EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),

                    GestureDetector(
                      onTap: () {},
                      child: const Icon(
                        Icons.camera_alt_rounded,
                        color: Color(0xFF888888),
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 10),

                    GestureDetector(
                      onTap: sending ? null : onSubmit,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: sending
                              ? const Color(0xFFAAAAAA)
                              : const Color(0xFF2E9E50),
                          shape: BoxShape.circle,
                        ),
                        child: sending
                            ? const Padding(
                                padding: EdgeInsets.all(9),
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Icon(
                                Icons.send_rounded,
                                color: Colors.white,
                                size: 18,
                              ),
                      ),
                    ),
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
