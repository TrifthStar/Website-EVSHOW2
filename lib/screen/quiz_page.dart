import 'package:flutter/material.dart';
//import 'dart:async';

class QuizQuestion {
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;

  const QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });
}

const List<QuizQuestion> _questionsEV = [
  QuizQuestion(
    question: 'Di kawasan mana Enchanting Valley berada?',
    options: ['Sentul, Bogor', 'Cisarua, Bogor', 'Ciawi, Bogor', 'Puncak, Sukabumi'],
    correctIndex: 1,
    explanation:
        'Enchanting Valley terletak di Cisarua, Bogor — dikelilingi pegunungan yang membuat suasananya sejuk dan menyegarkan.',
  ),
  QuizQuestion(
    question: 'Pertunjukan satwa edukatif apa yang menjadi unggulan di Enchanting Valley?',
    options: ['Animal Safari', 'Edu Animal Show', 'Zoo Parade', 'Wild Show'],
    correctIndex: 1,
    explanation:
        'Edu Animal Show adalah pertunjukan edukatif yang menampilkan berbagai hewan, menjadi salah satu atraksi favorit pengunjung.',
  ),
  QuizQuestion(
    question: 'Pertunjukan musik tradisional apa yang bisa dinikmati di Enchanting Valley?',
    options: ['Gamelan Show', 'Angklung Show', 'Wayang Show', 'Rampak Gendang'],
    correctIndex: 1,
    explanation:
        'Enchanting Valley menampilkan Angklung Show — pertunjukan alat musik bambu khas Jawa Barat yang unik dan menarik.',
  ),
  QuizQuestion(
    question: 'Wahana naik hewan apa yang tersedia untuk anak-anak di Enchanting Valley?',
    options: ['Mini Train', 'Camel Ride', 'Pony Ride', 'Elephant Ride'],
    correctIndex: 2,
    explanation:
        'Pony Ride adalah aktivitas favorit keluarga — anak-anak bisa menunggang kuda poni di area yang telah disediakan.',
  ),
  QuizQuestion(
    question: 'Apa yang membuat suasana Enchanting Valley terasa istimewa dibanding wisata kota?',
    options: [
      'Dekat dengan pantai dan laut',
      'Dikelilingi pegunungan yang membuat suasana sejuk',
      'Berada di tengah pusat perbelanjaan',
      'Memiliki danau buatan yang luas',
    ],
    correctIndex: 1,
    explanation:
        'Pegunungan yang mengelilingi taman menciptakan suasana sejuk, asri, dan menyegarkan — cocok untuk melepas penat.',
  ),
  QuizQuestion(
    question: 'Jam buka Enchanting Valley pada hari Sabtu dan Minggu adalah?',
    options: ['07.00 – 16.00 WIB', '08.00 – 18.00 WIB', '09.00 – 17.00 WIB', '10.00 – 20.00 WIB'],
    correctIndex: 1,
    explanation:
        'Di akhir pekan (Sabtu–Minggu), Enchanting Valley buka lebih awal pukul 08.00 dan tutup pukul 18.00 WIB.',
  ),
  QuizQuestion(
    question: 'Pertunjukan seni apa yang bernama "Lila Show" di Enchanting Valley?',
    options: ['Pertunjukan sulap', 'Hiburan seni pertunjukan', 'Konser musik modern', 'Pertunjukan wayang kulit'],
    correctIndex: 1,
    explanation:
        'Lila Show adalah salah satu hiburan seni pertunjukan yang bisa dinikmati pengunjung Enchanting Valley.',
  ),
];

const List<QuizQuestion> _questionsKulinerWisata = [
  QuizQuestion(
    question: 'Makanan khas Bogor yang berupa sayuran atau buah diasinkan dengan larutan cuka disebut?',
    options: ['Lotek', 'Asinan Bogor', 'Karedok', 'Rujak Ulek'],
    correctIndex: 1,
    explanation:
        'Asinan Bogor adalah kuliner ikonik Bogor — sayuran atau buah segar yang diasinkan dengan kuah kuning pedas manis.',
  ),
  QuizQuestion(
    question: 'Oleh-oleh roti mini khas Bogor yang terkenal dan banyak dijual di Jalan Sudirman adalah?',
    options: ['Roti Bakar Bogor', 'Roti Unyil', 'Roti Kukus', 'Roti Gambang'],
    correctIndex: 1,
    explanation:
        'Roti Unyil adalah roti mungil berukuran 3–5 cm dengan berbagai varian rasa yang menjadi oleh-oleh wajib dari Bogor.',
  ),
  QuizQuestion(
    question: 'Makanan khas Bogor yang terbuat dari taoge namun sebenarnya ditumis bukan digoreng disebut?',
    options: ['Tauge Rebus', 'Tauge Goreng', 'Toge Balado', 'Toge Kukus'],
    correctIndex: 1,
    explanation:
        'Toge Goreng khas Bogor ditumis bersama oncom, mi kuning, dan tahu, lalu disajikan dengan kuah oncom yang gurih.',
  ),
  QuizQuestion(
    question: 'Kawasan konservasi tumbuhan bersejarah seluas 87 hektare di pusat Bogor adalah?',
    options: ['Taman Botani Sukorambi', 'Kebun Raya Bogor', 'Taman Safari Indonesia', 'Hutan Kota Bogor'],
    correctIndex: 1,
    explanation:
        'Kebun Raya Bogor didirikan tahun 1817 oleh pemerintah kolonial Belanda, memiliki lebih dari 15.000 spesimen tumbuhan.',
  ),
  QuizQuestion(
    question: 'Taman Safari Indonesia terletak di kawasan mana di Bogor?',
    options: ['Sentul', 'Citeureup', 'Cisarua', 'Ciawi'],
    correctIndex: 2,
    explanation:
        'Taman Safari Indonesia berlokasi di Cisarua, Kabupaten Bogor — termasuk taman safari terbesar di Asia Tenggara.',
  ),
  QuizQuestion(
    question: 'Minuman segar khas Bogor yang terbuat dari buah pala disebut?',
    options: ['Es Cendol', 'Es Doger', 'Es Pala', 'Es Cincau'],
    correctIndex: 2,
    explanation:
        'Es Pala adalah minuman tradisional khas Bogor yang menyegarkan, dibuat dari buah pala yang tumbuh subur di daerah tersebut.',
  ),
  QuizQuestion(
    question: 'Kawasan wisata pegunungan paling populer di Bogor dengan kebun teh membentang di ketinggian sekitar 1.500 mdpl adalah?',
    options: ['Kawasan Sentul', 'Kawasan Puncak', 'Kawasan Gunung Gede', 'Kawasan Sukabumi'],
    correctIndex: 1,
    explanation:
        'Kawasan Puncak dengan kebun teh yang hijau dan udara segar menjadi destinasi wisata favorit dari Jakarta dan sekitarnya.',
  ),
];

List<QuizQuestion> _getQuestions(String quizId) {
  switch (quizId) {
    case 'kuliner_wisata_bogor':
      return _questionsKulinerWisata;
    case 'enchanting_valley':
    default:
      return _questionsEV;
  }
}

String _getQuizTitle(String quizId) {
  switch (quizId) {
    case 'kuliner_wisata_bogor':
      return 'Kuliner & Wisata Bogor';
    case 'enchanting_valley':
    default:
      return 'Enchanting Valley';
  }
}

class QuizPage extends StatefulWidget {
  final String quizId;
  const QuizPage({super.key, this.quizId = 'enchanting_valley'});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> with TickerProviderStateMixin {
  int _currentIndex = 0;
  int? _selectedOption;
  bool _answered = false;
  int _score = 0;
  bool _finished = false;

  List<QuizQuestion> get _questions => _getQuestions(widget.quizId);
  String get _quizTitle => _getQuizTitle(widget.quizId);

  late AnimationController _progressController;
  late AnimationController _cardController;
  late Animation<double> _cardSlide;

  @override
  void initState() {
    super.initState();
    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _cardController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _cardSlide = Tween<double>(begin: 60, end: 0).animate(
      CurvedAnimation(parent: _cardController, curve: Curves.easeOutCubic),
    );
    _cardController.forward();
    _updateProgress();
  }

  void _updateProgress() {
    _progressController.animateTo(
      (_currentIndex + 1) / _questions.length,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
    );
  }

  void _selectOption(int index) {
    if (_answered) return;
    setState(() {
      _selectedOption = index;
      _answered = true;
      if (index == _questions[_currentIndex].correctIndex) _score++;
    });
  }

  void _nextQuestion() {
    if (_currentIndex < _questions.length - 1) {
      _cardController.reverse().then((_) {
        setState(() {
          _currentIndex++;
          _selectedOption = null;
          _answered = false;
        });
        _updateProgress();
        _cardController.forward();
      });
    } else {
      setState(() => _finished = true);
    }
  }

  @override
  void dispose() {
    _progressController.dispose();
    _cardController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2FAF4),
      body: _finished
          ? _ResultScreen(
              score: _score,
              total: _questions.length,
              quizTitle: _quizTitle,
              onRestart: () {
                setState(() {
                  _currentIndex = 0;
                  _selectedOption = null;
                  _answered = false;
                  _score = 0;
                  _finished = false;
                });
                _progressController.animateTo(
                  1 / _questions.length,
                  duration: const Duration(milliseconds: 600),
                  curve: Curves.easeInOut,
                );
                _cardController.forward(from: 0);
              },
            )
          : _QuizBody(
              question: _questions[_currentIndex],
              questionIndex: _currentIndex,
              total: _questions.length,
              selectedOption: _selectedOption,
              answered: _answered,
              progressController: _progressController,
              cardSlide: _cardSlide,
              onSelect: _selectOption,
              onNext: _nextQuestion,
            ),
    );
  }
}

class _QuizBody extends StatelessWidget {
  final QuizQuestion question;
  final int questionIndex;
  final int total;
  final int? selectedOption;
  final bool answered;
  final AnimationController progressController;
  final Animation<double> cardSlide;
  final void Function(int) onSelect;
  final VoidCallback onNext;

  const _QuizBody({
    required this.question,
    required this.questionIndex,
    required this.total,
    required this.selectedOption,
    required this.answered,
    required this.progressController,
    required this.cardSlide,
    required this.onSelect,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          // ── Header ──
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.maybePop(context),
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.07),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: const Icon(Icons.arrow_back_ios_new_rounded,
                        size: 16, color: Color(0xFF1D7A3A)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'KUIS ENCHANTING VALLEY',
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 13,
                          color: Color(0xFF1D7A3A),
                          letterSpacing: 1.2,
                        ),
                      ),
                      Text(
                        'Pertanyaan ${questionIndex + 1} dari $total',
                        style: const TextStyle(
                            fontSize: 12, color: Color(0xFF888888)),
                      ),
                    ],
                  ),
                ),
                // Score badge
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1D7A3A),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.star_rounded,
                          size: 14, color: Color(0xFFFFD700)),
                      const SizedBox(width: 4),
                      Text(
                        'Skor: ${answered && selectedOption == question.correctIndex ? (questionIndex + 1).toString() : questionIndex.toString()}',
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ── Progress Bar ──
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: AnimatedBuilder(
                animation: progressController,
                builder: (_, __) => LinearProgressIndicator(
                  value: progressController.value,
                  minHeight: 7,
                  backgroundColor: const Color(0xFFD0EDD8),
                  valueColor: const AlwaysStoppedAnimation(Color(0xFF2E9E50)),
                ),
              ),
            ),
          ),

          const SizedBox(height: 24),

          // ── Question + Options ──
          Expanded(
            child: AnimatedBuilder(
              animation: cardSlide,
              builder: (_, child) => Transform.translate(
                offset: Offset(0, cardSlide.value),
                child: Opacity(
                  opacity: (1 - cardSlide.value / 60).clamp(0.0, 1.0),
                  child: child,
                ),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Question card
                    Container(
                      padding: const EdgeInsets.all(22),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF2E9E50), Color(0xFF1D7A3A)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF2E9E50).withOpacity(0.35),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(50),
                            ),
                            child: Text(
                              'Q${questionIndex + 1}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w900,
                                fontSize: 12,
                                letterSpacing: 1,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            question.question,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Options
                    ...List.generate(question.options.length, (i) {
                      return _OptionTile(
                        label: question.options[i],
                        index: i,
                        selected: selectedOption == i,
                        answered: answered,
                        correct: i == question.correctIndex,
                        onTap: () => onSelect(i),
                      );
                    }),

                    // Explanation
                    if (answered) ...[
                      const SizedBox(height: 12),
                      _ExplanationBanner(
                        isCorrect: selectedOption == question.correctIndex,
                        text: question.explanation,
                      ),
                    ],

                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ),

          // ── Next Button ──
          AnimatedOpacity(
            opacity: answered ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 300),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
              child: GestureDetector(
                onTap: answered ? onNext : null,
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1D7A3A),
                    borderRadius: BorderRadius.circular(50),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF1D7A3A).withOpacity(0.4),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        questionIndex < total - 1
                            ? 'Pertanyaan Berikutnya'
                            : 'Lihat Hasil',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 15,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.arrow_forward_rounded,
                          color: Colors.white, size: 18),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}


class _OptionTile extends StatefulWidget {
  final String label;
  final int index;
  final bool selected;
  final bool answered;
  final bool correct;
  final VoidCallback onTap;

  const _OptionTile({
    required this.label,
    required this.index,
    required this.selected,
    required this.answered,
    required this.correct,
    required this.onTap,
  });

  @override
  State<_OptionTile> createState() => _OptionTileState();
}

class _OptionTileState extends State<_OptionTile>
    with SingleTickerProviderStateMixin {
  late AnimationController _shakeCtrl;
  late Animation<double> _shake;

  @override
  void initState() {
    super.initState();
    _shakeCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 400));
    _shake = TweenSequence([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: -6.0), weight: 1),
      TweenSequenceItem(tween: Tween(begin: -6.0, end: 6.0), weight: 2),
      TweenSequenceItem(tween: Tween(begin: 6.0, end: -4.0), weight: 2),
      TweenSequenceItem(tween: Tween(begin: -4.0, end: 0.0), weight: 1),
    ]).animate(CurvedAnimation(parent: _shakeCtrl, curve: Curves.easeInOut));
  }

  @override
  void didUpdateWidget(_OptionTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selected && widget.answered && !widget.correct) {
      _shakeCtrl.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _shakeCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Color bg = Colors.white;
    Color border = const Color(0xFFE0E0E0);
    Color textColor = const Color(0xFF333333);
    Color? iconBg;
    IconData? icon;
    Color? iconColor;

    if (widget.answered) {
      if (widget.correct) {
        bg = const Color(0xFFE8F8EE);
        border = const Color(0xFF2E9E50);
        textColor = const Color(0xFF1D6B35);
        iconBg = const Color(0xFF2E9E50);
        icon = Icons.check_rounded;
        iconColor = Colors.white;
      } else if (widget.selected && !widget.correct) {
        bg = const Color(0xFFFFF0F0);
        border = const Color(0xFFE05252);
        textColor = const Color(0xFFB83232);
        iconBg = const Color(0xFFE05252);
        icon = Icons.close_rounded;
        iconColor = Colors.white;
      } else {
        bg = const Color(0xFFF8F8F8);
        border = const Color(0xFFE8E8E8);
        textColor = const Color(0xFFAAAAAA);
      }
    } else if (widget.selected) {
      bg = const Color(0xFFEAF6EF);
      border = const Color(0xFF2E9E50);
    }

    final letters = ['A', 'B', 'C', 'D'];

    return AnimatedBuilder(
      animation: _shake,
      builder: (_, child) =>
          Transform.translate(offset: Offset(_shake.value, 0), child: child),
      child: GestureDetector(
        onTap: widget.answered ? null : widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: border, width: 1.8),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: iconBg ??
                      (widget.selected && !widget.answered
                          ? const Color(0xFF2E9E50)
                          : const Color(0xFFF0F0F0)),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: icon != null
                      ? Icon(icon, color: iconColor, size: 18)
                      : Text(
                          letters[widget.index],
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 14,
                            color: widget.selected && !widget.answered
                                ? Colors.white
                                : const Color(0xFF888888),
                          ),
                        ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  widget.label,
                  style: TextStyle(
                    fontSize: 14,
                    color: textColor,
                    fontWeight: widget.correct && widget.answered
                        ? FontWeight.w700
                        : FontWeight.w500,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ExplanationBanner extends StatelessWidget {
  final bool isCorrect;
  final String text;

  const _ExplanationBanner({required this.isCorrect, required this.text});

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: 1,
      duration: const Duration(milliseconds: 400),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isCorrect
              ? const Color(0xFFE8F8EE)
              : const Color(0xFFFFF4F4),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isCorrect
                ? const Color(0xFF2E9E50).withOpacity(0.4)
                : const Color(0xFFE05252).withOpacity(0.4),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: isCorrect
                    ? const Color(0xFF2E9E50)
                    : const Color(0xFFE05252),
                shape: BoxShape.circle,
              ),
              child: Icon(
                isCorrect ? Icons.lightbulb_rounded : Icons.info_rounded,
                color: Colors.white,
                size: 14,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isCorrect ? 'Jawaban Benar! 🎉' : 'Kurang Tepat',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 13,
                      color: isCorrect
                          ? const Color(0xFF1D6B35)
                          : const Color(0xFFB83232),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    text,
                    style: TextStyle(
                      fontSize: 12.5,
                      color: isCorrect
                          ? const Color(0xFF3A7A50)
                          : const Color(0xFF8B4444),
                      height: 1.5,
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

class _ResultScreen extends StatefulWidget {
  final int score;
  final int total;
  final VoidCallback onRestart;
  final String quizTitle;

  const _ResultScreen({
    required this.score,
    required this.total,
    required this.onRestart,
    required this.quizTitle,
  });

  @override
  State<_ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<_ResultScreen>
    with TickerProviderStateMixin {
  late AnimationController _heroCtrl;
  late AnimationController _cardsCtrl;
  late Animation<double> _heroScale;
  late Animation<double> _heroFade;

  @override
  void initState() {
    super.initState();
    _heroCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 700));
    _cardsCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 600));
    _heroScale = Tween<double>(begin: 0.6, end: 1.0).animate(
        CurvedAnimation(parent: _heroCtrl, curve: Curves.elasticOut));
    _heroFade = CurvedAnimation(parent: _heroCtrl, curve: Curves.easeOut);

    _heroCtrl.forward().then((_) => _cardsCtrl.forward());
  }

  @override
  void dispose() {
    _heroCtrl.dispose();
    _cardsCtrl.dispose();
    super.dispose();
  }

  String get _grade {
    final pct = widget.score / widget.total;
    if (pct == 1.0) return 'Sempurna!';
    if (pct >= 0.8) return 'Luar Biasa!';
    if (pct >= 0.6) return 'Bagus!';
    if (pct >= 0.4) return 'Lumayan!';
    return 'Ayo Coba Lagi!';
  }

  String get _emoji {
    final pct = widget.score / widget.total;
    if (pct == 1.0) return '🏆';
    if (pct >= 0.8) return '🌟';
    if (pct >= 0.6) return '👏';
    if (pct >= 0.4) return '💪';
    return '📚';
  }

  Color get _gradeColor {
    final pct = widget.score / widget.total;
    if (pct >= 0.8) return const Color(0xFF2E9E50);
    if (pct >= 0.6) return const Color(0xFF4A9ED4);
    if (pct >= 0.4) return const Color(0xFFE09A2A);
    return const Color(0xFFE05252);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        child: Column(
          children: [
            // ── Hero ──
            FadeTransition(
              opacity: _heroFade,
              child: ScaleTransition(
                scale: _heroScale,
                child: Column(
                  children: [
                    Container(
                      width: 110,
                      height: 110,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [
                            _gradeColor.withOpacity(0.25),
                            _gradeColor.withOpacity(0.06),
                          ],
                        ),
                        border: Border.all(color: _gradeColor, width: 3),
                      ),
                      child: Center(
                        child: Text(_emoji,
                            style: const TextStyle(fontSize: 44)),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      _grade,
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w900,
                        color: _gradeColor,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Kamu menjawab ${widget.score} dari ${widget.total} pertanyaan dengan benar',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          fontSize: 14, color: Color(0xFF666666), height: 1.5),
                    ),
                    const SizedBox(height: 20),
                    _ScoreRing(
                        score: widget.score,
                        total: widget.total,
                        color: _gradeColor),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 32),

            // ── Stat Cards ──
            AnimatedBuilder(
              animation: _cardsCtrl,
              builder: (_, child) => Opacity(
                opacity: _cardsCtrl.value,
                child: Transform.translate(
                  offset: Offset(0, 30 * (1 - _cardsCtrl.value)),
                  child: child,
                ),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: _StatCard(
                          icon: Icons.check_circle_rounded,
                          color: const Color(0xFF2E9E50),
                          label: 'Benar',
                          value: '${widget.score}',
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _StatCard(
                          icon: Icons.cancel_rounded,
                          color: const Color(0xFFE05252),
                          label: 'Salah',
                          value: '${widget.total - widget.score}',
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _StatCard(
                          icon: Icons.percent_rounded,
                          color: const Color(0xFF4A9ED4),
                          label: 'Akurasi',
                          value:
                              '${((widget.score / widget.total) * 100).round()}%',
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Info card
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF2E9E50), Color(0xFF1D7A3A)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Icon(Icons.place_rounded,
                              color: Colors.white, size: 26),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.quizTitle,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 15,
                                ),
                              ),
                              const SizedBox(height: 3),
                              const Text(
                                'Bogor · Wisata Edukatif',
                                style: TextStyle(
                                  color: Color(0xFFBBEECC),
                                  fontSize: 12.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.arrow_forward_ios_rounded,
                            color: Colors.white, size: 14),
                      ],
                    ),
                  ),

                  const SizedBox(height: 12),

                  Row(
                    children: [
                      Expanded(
                        child: _ActionCard(
                          icon: Icons.share_rounded,
                          label: 'Bagikan\nHasil',
                          color: const Color(0xFF4A9ED4),
                          onTap: () {},
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _ActionCard(
                          icon: Icons.tips_and_updates_rounded,
                          label: 'Tips\nBerkunjung',
                          color: const Color(0xFFE09A2A),
                          onTap: () {},
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _ActionCard(
                          icon: Icons.map_rounded,
                          label: 'Lihat\nPeta',
                          color: const Color(0xFF9B59B6),
                          onTap: () {},
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            // ── Buttons ──
            GestureDetector(
              onTap: widget.onRestart,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: const Color(0xFF1D7A3A),
                  borderRadius: BorderRadius.circular(50),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF2E9E50).withOpacity(0.4),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.refresh_rounded, color: Colors.white, size: 18),
                    SizedBox(width: 8),
                    Text(
                      'Coba Lagi',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            GestureDetector(
              onTap: () => Navigator.maybePop(context),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(50),
                  border: Border.all(
                      color: const Color(0xFF2E9E50).withOpacity(0.5),
                      width: 1.5),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.06),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.home_rounded,
                        color: Color(0xFF1D7A3A), size: 18),
                    SizedBox(width: 8),
                    Text(
                      'Kembali ke Beranda',
                      style: TextStyle(
                        color: Color(0xFF1D7A3A),
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  SCORE RING WIDGET
// ─────────────────────────────────────────────
class _ScoreRing extends StatelessWidget {
  final int score;
  final int total;
  final Color color;

  const _ScoreRing(
      {required this.score, required this.total, required this.color});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 90,
      height: 90,
      child: Stack(
        alignment: Alignment.center,
        children: [
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: score / total),
            duration: const Duration(milliseconds: 900),
            curve: Curves.easeOutCubic,
            builder: (_, val, __) => CircularProgressIndicator(
              value: val,
              strokeWidth: 8,
              backgroundColor: color.withOpacity(0.15),
              valueColor: AlwaysStoppedAnimation(color),
              strokeCap: StrokeCap.round,
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '$score/$total',
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 18,
                  color: color,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  STAT CARD
// ─────────────────────────────────────────────
class _StatCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String label;
  final String value;

  const _StatCard({
    required this.icon,
    required this.color,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 18,
              color: color,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(fontSize: 11, color: Color(0xFF999999)),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  ACTION CARD
// ─────────────────────────────────────────────
class _ActionCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _ActionCard({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(height: 7),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: Color(0xFF555555),
                height: 1.3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}