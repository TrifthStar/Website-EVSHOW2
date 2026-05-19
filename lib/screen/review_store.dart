import 'package:flutter/material.dart';

enum ReviewSentiment { puas, biasa, kurang }

class Review {
  final String username;
  final String message;
  final ReviewSentiment sentiment;
  final DateTime createdAt;

  const Review({
    required this.username,
    required this.message,
    required this.sentiment,
    required this.createdAt,
  });
}

// ─────────────────────────────────────────────
//  STORE  (singleton ValueNotifier — no extra packages needed)
// ─────────────────────────────────────────────
class ReviewStore {
  ReviewStore._();
  static final ReviewStore instance = ReviewStore._();

  final ValueNotifier<List<Review>> reviews = ValueNotifier([
    Review(
      username: 'anonymous6767',
      message:
          'tempatnya adem banget deh, bikin nyaman. suasana gunungnya juga indah banget.',
      sentiment: ReviewSentiment.puas,
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
  ]);

  void add(Review r) {
    reviews.value = [r, ...reviews.value];
  }

  Review? get latest => reviews.value.isEmpty ? null : reviews.value.first;
}