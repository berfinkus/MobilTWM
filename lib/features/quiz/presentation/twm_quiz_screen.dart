import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/theme/app_theme.dart';

class TwmQuizScreen extends StatefulWidget {
  const TwmQuizScreen({super.key});

  @override
  State<TwmQuizScreen> createState() => _TwmQuizScreenState();
}

class _TwmQuizScreenState extends State<TwmQuizScreen> {
  int _tab = 0;
  int _solvedToday = 12;
  int _correctToday = 9;

  void _startQuiz(QuizSubject subject) {
    Navigator.of(context)
        .push<int>(
          MaterialPageRoute(
            builder: (_) => QuizSessionScreen(subject: subject),
          ),
        )
        .then((correct) {
          if (correct == null) return;
          setState(() {
            _solvedToday += quizQuestionsFor(subject).length;
            _correctToday += correct;
          });
        });
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      _HomeTab(
        solvedToday: _solvedToday,
        correctToday: _correctToday,
        onStart: _startQuiz,
      ),
      _LibraryTab(onStart: _startQuiz),
      _ProgressTab(solvedToday: _solvedToday, correctToday: _correctToday),
    ];
    return Scaffold(
      body: SafeArea(child: screens[_tab]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (value) => setState(() => _tab = value),
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFF3DCE2),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Ana sayfa',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book_rounded),
            label: 'Soru bankası',
          ),
          NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined),
            selectedIcon: Icon(Icons.bar_chart_rounded),
            label: 'İlerleme',
          ),
        ],
      ),
    );
  }
}

class _HomeTab extends StatelessWidget {
  const _HomeTab({
    required this.solvedToday,
    required this.correctToday,
    required this.onStart,
  });

  final int solvedToday;
  final int correctToday;
  final ValueChanged<QuizSubject> onStart;

  @override
  Widget build(BuildContext context) {
    final accuracy = solvedToday == 0 ? 0 : (correctToday * 100 ~/ solvedToday);
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
      children: [
        Row(
          children: [
            const _TwmMark(),
            const SizedBox(width: 10),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'TWM',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
                  ),
                  Text(
                    'Türkiye ile öğren',
                    style: TextStyle(color: Color(0xFF6A7480)),
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.notifications_none_rounded),
            ),
          ],
        ),
        const SizedBox(height: 24),
        const Text(
          'Merhaba, Berfin 👋',
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 6),
        const Text(
          'Bugün hedefin için küçük bir adım at.',
          style: TextStyle(fontSize: 15, color: Color(0xFF65717E)),
        ),
        const SizedBox(height: 20),
        _DailyGoalCard(solved: solvedToday, accuracy: accuracy),
        const SizedBox(height: 25),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Dersini seç',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
            ),
            TextButton(onPressed: () {}, child: const Text('Tümü')),
          ],
        ),
        const SizedBox(height: 8),
        ...QuizSubject.values.map(
          (subject) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _SubjectCard(
              subject: subject,
              onTap: () => onStart(subject),
            ),
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'Hızlı başlangıç',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 10),
        _QuickQuizCard(onStart: () => onStart(QuizSubject.generalCulture)),
      ],
    );
  }
}

class _DailyGoalCard extends StatelessWidget {
  const _DailyGoalCard({required this.solved, required this.accuracy});
  final int solved;
  final int accuracy;

  @override
  Widget build(BuildContext context) {
    const target = 20;
    final progress = (solved / target).clamp(0.0, 1.0);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.primary,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: Color(0x337C1F35),
            blurRadius: 16,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: const BoxDecoration(
                  color: Color(0x33FFFFFF),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.local_fire_department_rounded,
                  color: Color(0xFFFFD278),
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Günlük hedefin',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      '20 soru çöz',
                      style: TextStyle(color: Color(0xFFF7DCE3), fontSize: 13),
                    ),
                  ],
                ),
              ),
              Text(
                '$solved / $target',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 9,
              color: const Color(0xFFFFD278),
              backgroundColor: const Color(0x55FFFFFF),
            ),
          ),
          const SizedBox(height: 13),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Bugünkü doğruluk: %$accuracy',
              style: const TextStyle(
                color: Color(0xFFF7DCE3),
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SubjectCard extends StatelessWidget {
  const _SubjectCard({required this.subject, required this.onTap});
  final QuizSubject subject;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: Colors.white,
    borderRadius: BorderRadius.circular(20),
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: subject.tint,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(subject.icon, color: subject.color, size: 28),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    subject.title,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subject.description,
                    style: const TextStyle(
                      color: Color(0xFF77808A),
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios_rounded,
              size: 16,
              color: Color(0xFF7C1F35),
            ),
          ],
        ),
      ),
    ),
  );
}

class _QuickQuizCard extends StatelessWidget {
  const _QuickQuizCard({required this.onStart});
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      color: const Color(0xFFE8F2F8),
      borderRadius: BorderRadius.circular(22),
      border: Border.all(color: const Color(0xFFB5D2E4)),
    ),
    child: Row(
      children: [
        const Icon(Icons.bolt_rounded, color: AppTheme.sky, size: 34),
        const SizedBox(width: 14),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '5 soruluk hızlı tekrar',
                style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
              ),
              Text(
                'Genel kültür karışık testi',
                style: TextStyle(color: Color(0xFF5A7183), fontSize: 13),
              ),
            ],
          ),
        ),
        FilledButton(
          onPressed: onStart,
          style: FilledButton.styleFrom(
            minimumSize: const Size(82, 42),
            padding: const EdgeInsets.symmetric(horizontal: 13),
          ),
          child: const Text('Başla'),
        ),
      ],
    ),
  );
}

class _LibraryTab extends StatelessWidget {
  const _LibraryTab({required this.onStart});
  final ValueChanged<QuizSubject> onStart;

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(20),
    children: [
      const Text(
        'Soru bankası',
        style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900),
      ),
      const SizedBox(height: 6),
      const Text(
        'Konuna göre seç, düzenli pratik yap.',
        style: TextStyle(color: Color(0xFF687482)),
      ),
      const SizedBox(height: 22),
      ...QuizSubject.values.map(
        (subject) => Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _SubjectCard(subject: subject, onTap: () => onStart(subject)),
        ),
      ),
      const SizedBox(height: 12),
      const Text(
        'Denemeler',
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
      ),
      const SizedBox(height: 10),
      const _ExamTile(
        title: 'KPSS Genel Kültür Mini Deneme',
        subtitle: '20 soru · 25 dakika',
        icon: Icons.assignment_rounded,
      ),
      const SizedBox(height: 10),
      const _ExamTile(
        title: 'YKS Sosyal Bilimler Tekrarı',
        subtitle: '15 soru · 18 dakika',
        icon: Icons.timer_outlined,
      ),
    ],
  );
}

class _ExamTile extends StatelessWidget {
  const _ExamTile({
    required this.title,
    required this.subtitle,
    required this.icon,
  });
  final String title;
  final String subtitle;
  final IconData icon;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
    ),
    child: Row(
      children: [
        Icon(icon, color: AppTheme.primary),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
              Text(
                subtitle,
                style: const TextStyle(color: Color(0xFF737E88), fontSize: 12),
              ),
            ],
          ),
        ),
        const Icon(Icons.chevron_right_rounded),
      ],
    ),
  );
}

class _ProgressTab extends StatelessWidget {
  const _ProgressTab({required this.solvedToday, required this.correctToday});
  final int solvedToday;
  final int correctToday;

  @override
  Widget build(BuildContext context) {
    final accuracy = solvedToday == 0 ? 0 : correctToday * 100 ~/ solvedToday;
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          'İlerlemen',
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 6),
        const Text(
          'Çözdükçe güçlü yanlarını keşfet.',
          style: TextStyle(color: Color(0xFF687482)),
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            Expanded(
              child: _StatCard(
                value: '$solvedToday',
                label: 'Bugün çözülen',
                icon: Icons.edit_note_rounded,
                color: AppTheme.primary,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _StatCard(
                value: '%$accuracy',
                label: 'Doğruluk',
                icon: Icons.verified_rounded,
                color: AppTheme.sky,
              ),
            ),
          ],
        ),
        const SizedBox(height: 26),
        const Text(
          'Ders bazında başarı',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 12),
        const _ProgressRow(
          title: 'Tarih',
          value: .72,
          color: Color(0xFF7C1F35),
        ),
        const _ProgressRow(
          title: 'Coğrafya',
          value: .58,
          color: Color(0xFF4F8CB8),
        ),
        const _ProgressRow(
          title: 'Genel kültür',
          value: .66,
          color: Color(0xFFBE8A3A),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.value,
    required this.label,
    required this.icon,
    required this.color,
  });
  final String value;
  final String label;
  final IconData icon;
  final Color color;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: color),
        const SizedBox(height: 18),
        Text(
          value,
          style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w900),
        ),
        Text(
          label,
          style: const TextStyle(color: Color(0xFF75808A), fontSize: 12),
        ),
      ],
    ),
  );
}

class _ProgressRow extends StatelessWidget {
  const _ProgressRow({
    required this.title,
    required this.value,
    required this.color,
  });
  final String title;
  final double value;
  final Color color;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 18),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
            Text(
              '%${(value * 100).round()}',
              style: const TextStyle(fontWeight: FontWeight.w800),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: value,
            minHeight: 10,
            color: color,
            backgroundColor: const Color(0xFFE4E7E9),
          ),
        ),
      ],
    ),
  );
}

class QuizSessionScreen extends StatefulWidget {
  const QuizSessionScreen({
    super.key,
    required this.subject,
    this.accountEmail,
  });
  final QuizSubject subject;
  final String? accountEmail;
  @override
  State<QuizSessionScreen> createState() => _QuizSessionScreenState();
}

class _QuizSessionScreenState extends State<QuizSessionScreen> {
  late final List<QuizQuestion> _questions;
  int _index = 0;
  int? _selected;
  int _correct = 0;
  bool _checked = false;

  Future<void> _saveForReview(QuizQuestion question) async {
    final prefs = await SharedPreferences.getInstance();
    final key =
        'twm.review.${(widget.accountEmail ?? 'misafir').toLowerCase()}';
    final items = prefs.getStringList(key) ?? <String>[];
    final entry =
        '${question.text}\nDoğru cevap: ${question.options[question.answerIndex]}\n${question.explanation}';
    if (!items.contains(entry)) {
      items.add(entry);
      await prefs.setStringList(key, items);
    }
  }

  @override
  void initState() {
    super.initState();
    _questions = quizQuestionsFor(widget.subject);
  }

  void _checkOrNext() {
    if (_selected == null && !_checked) return;
    if (!_checked) {
      if (_selected != _questions[_index].answerIndex) {
        _saveForReview(_questions[_index]);
      }
      setState(() {
        _checked = true;
        if (_selected == _questions[_index].answerIndex) _correct++;
      });
      return;
    }
    if (_index == _questions.length - 1) {
      Navigator.pop(context, _correct);
      return;
    }
    setState(() {
      _index++;
      _selected = null;
      _checked = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final question = _questions[_index];
    return Scaffold(
      appBar: AppBar(title: Text(widget.subject.title), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Soru ${_index + 1} / ${_questions.length}',
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
                const Icon(Icons.menu_book_outlined, size: 20),
              ],
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: (_index + 1) / _questions.length,
                minHeight: 8,
                color: widget.subject.color,
                backgroundColor: const Color(0xFFE3E5E8),
              ),
            ),
            const SizedBox(height: 28),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Text(
                question.text,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  height: 1.35,
                ),
              ),
            ),
            const SizedBox(height: 22),
            ...List.generate(
              question.options.length,
              (optionIndex) => Padding(
                padding: const EdgeInsets.only(bottom: 11),
                child: _AnswerOption(
                  label: String.fromCharCode(65 + optionIndex),
                  text: question.options[optionIndex],
                  selected: _selected == optionIndex,
                  checked: _checked,
                  correct: question.answerIndex == optionIndex,
                  onTap: () {
                    if (!_checked) setState(() => _selected = optionIndex);
                  },
                ),
              ),
            ),
            if (_checked)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  question.explanation,
                  style: const TextStyle(
                    color: Color(0xFF51606C),
                    height: 1.35,
                  ),
                ),
              ),
            if (!_checked)
              TextButton.icon(
                onPressed: () {
                  _saveForReview(question);
                  setState(() => _checked = true);
                },
                icon: const Icon(Icons.bookmark_add_outlined),
                label: const Text('Bilemiyorum · deftere ekle'),
              ),
            const Spacer(),
            FilledButton(
              onPressed: _selected == null && !_checked ? null : _checkOrNext,
              child: Text(
                _checked
                    ? (_index == _questions.length - 1
                          ? 'Testi bitir'
                          : 'Sonraki soru')
                    : 'Cevabı kontrol et',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AnswerOption extends StatelessWidget {
  const _AnswerOption({
    required this.label,
    required this.text,
    required this.selected,
    required this.checked,
    required this.correct,
    required this.onTap,
  });
  final String label;
  final String text;
  final bool selected;
  final bool checked;
  final bool correct;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    Color border = const Color(0xFFD9DEE3);
    Color bg = Colors.white;
    if (checked && correct) {
      border = const Color(0xFF2E926A);
      bg = const Color(0xFFE7F6EE);
    }
    if (checked && selected && !correct) {
      border = const Color(0xFFC64D53);
      bg = const Color(0xFFFFECEC);
    }
    if (!checked && selected) {
      border = AppTheme.primary;
      bg = const Color(0xFFF9ECEF);
    }
    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            border: Border.all(
              color: border,
              width: selected || correct ? 2 : 1,
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 15,
                backgroundColor: border,
                child: Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  text,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              if (checked && correct)
                const Icon(
                  Icons.check_circle_rounded,
                  color: Color(0xFF2E926A),
                ),
              if (checked && selected && !correct)
                const Icon(Icons.cancel_rounded, color: Color(0xFFC64D53)),
            ],
          ),
        ),
      ),
    );
  }
}

class _TwmMark extends StatelessWidget {
  const _TwmMark();
  @override
  Widget build(BuildContext context) => Container(
    width: 42,
    height: 42,
    decoration: BoxDecoration(
      color: AppTheme.primary,
      borderRadius: BorderRadius.circular(13),
    ),
    child: const Center(
      child: Text(
        'T',
        style: TextStyle(
          fontSize: 24,
          color: Colors.white,
          fontWeight: FontWeight.w900,
        ),
      ),
    ),
  );
}

enum QuizSubject { history, geography, generalCulture }

extension QuizSubjectInfo on QuizSubject {
  String get title => switch (this) {
    QuizSubject.history => 'Tarih',
    QuizSubject.geography => 'Coğrafya',
    QuizSubject.generalCulture => 'Genel kültür',
  };
  String get description => switch (this) {
    QuizSubject.history => 'Osmanlı, inkılap ve çağdaş Türk tarihi',
    QuizSubject.geography => 'Türkiye ve dünya coğrafyası',
    QuizSubject.generalCulture => 'Vatandaşlık, kültür, sanat ve güncel bilgi',
  };
  IconData get icon => switch (this) {
    QuizSubject.history => Icons.account_balance_rounded,
    QuizSubject.geography => Icons.public_rounded,
    QuizSubject.generalCulture => Icons.lightbulb_rounded,
  };
  Color get color => switch (this) {
    QuizSubject.history => const Color(0xFF7C1F35),
    QuizSubject.geography => const Color(0xFF397DA6),
    QuizSubject.generalCulture => const Color(0xFFB77A28),
  };
  Color get tint => switch (this) {
    QuizSubject.history => const Color(0xFFF3E0E5),
    QuizSubject.geography => const Color(0xFFE1F0F8),
    QuizSubject.generalCulture => const Color(0xFFFFF0D8),
  };
}

class QuizQuestion {
  const QuizQuestion({
    required this.text,
    required this.options,
    required this.answerIndex,
    required this.explanation,
  });
  final String text;
  final List<String> options;
  final int answerIndex;
  final String explanation;
}

List<QuizQuestion> quizQuestionsFor(QuizSubject subject) => switch (subject) {
  QuizSubject.history => const [
    QuizQuestion(
      text: 'Türkiye Büyük Millet Meclisi hangi tarihte açılmıştır?',
      options: [
        '19 Mayıs 1919',
        '23 Nisan 1920',
        '29 Ekim 1923',
        '24 Temmuz 1923',
      ],
      answerIndex: 1,
      explanation: 'TBMM, 23 Nisan 1920 tarihinde Ankara’da açılmıştır.',
    ),
    QuizQuestion(
      text: 'Osmanlı Devleti’nin ilk başkenti neresidir?',
      options: ['Bursa', 'Edirne', 'Söğüt', 'İstanbul'],
      answerIndex: 0,
      explanation: 'Osmanlı’nın ilk başkenti Bursa’dır.',
    ),
    QuizQuestion(
      text: 'Kurtuluş Savaşı’nda Batı Cephesi komutanı kimdir?',
      options: [
        'Kazım Karabekir',
        'İsmet İnönü',
        'Fevzi Çakmak',
        'Ali Fuat Cebesoy',
      ],
      answerIndex: 1,
      explanation: 'Batı Cephesi Komutanlığı görevini İsmet İnönü yürütmüştür.',
    ),
  ],
  QuizSubject.geography => const [
    QuizQuestion(
      text: 'Türkiye’nin en uzun akarsuyu hangisidir?',
      options: ['Kızılırmak', 'Fırat', 'Dicle', 'Sakarya'],
      answerIndex: 0,
      explanation: 'Kızılırmak, Türkiye sınırları içindeki en uzun akarsudur.',
    ),
    QuizQuestion(
      text: 'Aşağıdaki şehirlerden hangisi Ege Bölgesi’nde yer alır?',
      options: ['Sivas', 'Manisa', 'Rize', 'Kars'],
      answerIndex: 1,
      explanation: 'Manisa, Ege Bölgesi’nde bulunur.',
    ),
    QuizQuestion(
      text:
          'Türkiye’de yaz kuraklığının belirgin olduğu iklim tipi hangisidir?',
      options: ['Karadeniz', 'Akdeniz', 'Karasal', 'Sert karasal'],
      answerIndex: 1,
      explanation: 'Akdeniz ikliminde yazlar sıcak ve kuraktır.',
    ),
  ],
  QuizSubject.generalCulture => const [
    QuizQuestion(
      text: 'İstiklal Marşı’nın söz yazarı kimdir?',
      options: [
        'Yahya Kemal Beyatlı',
        'Mehmet Akif Ersoy',
        'Nazım Hikmet',
        'Tevfik Fikret',
      ],
      answerIndex: 1,
      explanation: 'İstiklal Marşı’nın sözleri Mehmet Akif Ersoy’a aittir.',
    ),
    QuizQuestion(
      text: 'Türkiye’nin ilk kadın başbakanı kimdir?',
      options: [
        'Tansu Çiller',
        'Sabiha Gökçen',
        'Türkan Saylan',
        'Halide Edib Adıvar',
      ],
      answerIndex: 0,
      explanation: 'Tansu Çiller, Türkiye’nin ilk kadın başbakanıdır.',
    ),
    QuizQuestion(
      text:
          'UNESCO Dünya Mirası Listesi’nde bulunan Kapadokya hangi ilde yer alır?',
      options: ['Nevşehir', 'Konya', 'Antalya', 'Mardin'],
      answerIndex: 0,
      explanation: 'Kapadokya’nın merkezinde Nevşehir ili bulunur.',
    ),
  ],
};
