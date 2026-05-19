import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../models/models.dart';
import '../widgets/common_widgets.dart';

class RatingScreen extends StatefulWidget {
  const RatingScreen({super.key});

  @override
  State<RatingScreen> createState() => _RatingScreenState();
}

class _RatingScreenState extends State<RatingScreen> {
  SentimentReview? _selectedFilter;
  SentimentReview? _inputSentiment;
  final TextEditingController _controller = TextEditingController();

  List<ReviewModel> get filteredReviews {
    if (_selectedFilter == null) return dummyReviews;
    return dummyReviews.where((r) => r.sentiment == _selectedFilter).toList();
  }

  void _submitReview() {
    if (_controller.text.trim().isEmpty || _inputSentiment == null) return;
    setState(() {
      dummyReviews.add(ReviewModel(
        username: 'Fauzan',
        komentar: _controller.text.trim(),
        sentiment: _inputSentiment!,
      ));
      _controller.clear();
      _inputSentiment = null;
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GreenGradientBg(
        child: Column(
          children: [
            // Header
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(Icons.arrow_back, color: Colors.white),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'RATING PENGUNJUNG',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Filter chips
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  _FilterChip(
                    label: 'PUAS',
                    selected: _selectedFilter == SentimentReview.puas,
                    onTap: () => setState(() {
                      _selectedFilter = _selectedFilter == SentimentReview.puas
                          ? null
                          : SentimentReview.puas;
                    }),
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    label: 'BIASA',
                    selected: _selectedFilter == SentimentReview.biasa,
                    onTap: () => setState(() {
                      _selectedFilter = _selectedFilter == SentimentReview.biasa
                          ? null
                          : SentimentReview.biasa;
                    }),
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    label: 'KURANG',
                    selected: _selectedFilter == SentimentReview.kurang,
                    onTap: () => setState(() {
                      _selectedFilter = _selectedFilter == SentimentReview.kurang
                          ? null
                          : SentimentReview.kurang;
                    }),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            // Reviews list
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: filteredReviews.length,
                itemBuilder: (context, i) {
                  final r = filteredReviews[i];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const CircleAvatar(
                                radius: 20, backgroundColor: Colors.grey),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(r.username,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 13)),
                                  Text(r.komentar,
                                      style: const TextStyle(
                                          fontSize: 12,
                                          color: Colors.black54)),
                                ],
                              ),
                            ),
                          ],
                        ),
                        if (i == filteredReviews.length - 1) ...[
                          const SizedBox(height: 8),
                          const PlaceholderImage(height: 80),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              _SentimentRadio(
                                label: 'puas',
                                value: SentimentReview.puas,
                                groupValue: _inputSentiment,
                                onChanged: (v) =>
                                    setState(() => _inputSentiment = v),
                              ),
                              const SizedBox(width: 16),
                              _SentimentRadio(
                                label: 'biasa',
                                value: SentimentReview.biasa,
                                groupValue: _inputSentiment,
                                onChanged: (v) =>
                                    setState(() => _inputSentiment = v),
                              ),
                              const SizedBox(width: 16),
                              _SentimentRadio(
                                label: 'kurang',
                                value: SentimentReview.kurang,
                                groupValue: _inputSentiment,
                                onChanged: (v) =>
                                    setState(() => _inputSentiment = v),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  );
                },
              ),
            ),
            // Input bar
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 10),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF0F0F0),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: TextField(
                        controller: _controller,
                        decoration: const InputDecoration(
                          hintText: 'TULIS KESAN MU TENTANG WISATA INI',
                          hintStyle:
                              TextStyle(color: Colors.black38, fontSize: 12),
                          border: InputBorder.none,
                          isDense: true,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.camera_alt_outlined, color: Colors.black45),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: _submitReview,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                          color: kPrimaryGreen, shape: BoxShape.circle),
                      child:
                          const Icon(Icons.send, color: Colors.white, size: 18),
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

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _FilterChip(
      {required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? kPrimaryGreen : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
              color: selected ? kPrimaryGreen : Colors.white.withOpacity(0.5)),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}

class _SentimentRadio extends StatelessWidget {
  final String label;
  final SentimentReview value;
  final SentimentReview? groupValue;
  final ValueChanged<SentimentReview?> onChanged;

  const _SentimentRadio({
    required this.label,
    required this.value,
    required this.groupValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Radio<SentimentReview>(
          value: value,
          onChanged: onChanged,
          activeColor: kPrimaryGreen,
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
        Text(label, style: const TextStyle(fontSize: 13)),
      ],
    );
  }
}