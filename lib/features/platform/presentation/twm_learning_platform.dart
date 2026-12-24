import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/theme/app_theme.dart';
import '../../auth/data/local_account_store.dart';
import '../../quiz/presentation/twm_quiz_screen.dart';
import '../../study/presentation/geography_map_screen.dart';
import '../../study/presentation/source_library_screen.dart';

class TwmLearningPlatform extends StatefulWidget {
  const TwmLearningPlatform({super.key});

  @override
  State<TwmLearningPlatform> createState() => _TwmLearningPlatformState();
}

class _TwmLearningPlatformState extends State<TwmLearningPlatform> {
  final _store = LocalAccountStore();
  TwmAccount? _account;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _restoreSession();
  }

  Future<void> _restoreSession() async {
    final account = await _store.readAccount();
    if (!mounted) return;
    setState(() {
      _account = account;
      _loading = false;
    });
  }

  void _signedIn(TwmAccount account) => setState(() => _account = account);

  Future<void> _signOut() async {
    await _store.signOut();
    if (mounted) setState(() => _account = null);
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if (_account == null) {
      return WelcomeScreen(store: _store, onSignedIn: _signedIn);
    }
    return LearningShell(account: _account!, onSignOut: _signOut);
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({
    super.key,
    required this.store,
    required this.onSignedIn,
  });
  final LocalAccountStore store;
  final ValueChanged<TwmAccount> onSignedIn;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
        children: [
          const Align(
            alignment: Alignment.centerLeft,
            child: _BrandMark(size: 54),
          ),
          const SizedBox(height: 30),
          Container(
            height: 200,
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppTheme.primary, Color(0xFFA64A61)],
              ),
              borderRadius: BorderRadius.circular(32),
            ),
            child: const Stack(
              children: [
                Positioned(
                  right: 22,
                  top: 24,
                  child: Icon(
                    Icons.account_tree_rounded,
                    size: 105,
                    color: Color(0x44FFFFFF),
                  ),
                ),
                Positioned(
                  left: 26,
                  bottom: 27,
                  child: Icon(
                    Icons.menu_book_rounded,
                    size: 55,
                    color: Color(0xFFFFD278),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          const Text(
            'Bilgini haritala,\nhedefine ulaş.',
            style: TextStyle(
              fontSize: 31,
              height: 1.12,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'KPSS ve YKS için konu özetleri, zihin haritaları, quizler ve kişisel çalışma takibi tek yerde.',
            style: TextStyle(
              fontSize: 16,
              height: 1.4,
              color: Color(0xFF64707C),
            ),
          ),
          const SizedBox(height: 30),
          FilledButton.icon(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) =>
                    RegisterScreen(store: store, onSignedIn: onSignedIn),
              ),
            ),
            icon: const Icon(Icons.person_add_alt_1_rounded),
            label: const Text('Hemen başla'),
          ),
          const SizedBox(height: 10),
          OutlinedButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) =>
                    SignInScreen(store: store, onSignedIn: onSignedIn),
              ),
            ),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(54),
              foregroundColor: AppTheme.primary,
              side: const BorderSide(color: AppTheme.primary),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
            child: const Text('Giriş yap'),
          ),
        ],
      ),
    ),
  );
}

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({
    super.key,
    required this.store,
    required this.onSignedIn,
  });
  final LocalAccountStore store;
  final ValueChanged<TwmAccount> onSignedIn;
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  int _goal = 20;
  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final account = await widget.store.register(
      name: _name.text.trim(),
      email: _email.text.trim(),
      dailyGoal: _goal,
    );
    widget.onSignedIn(account);
    if (mounted) Navigator.of(context).popUntil((route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Hesap oluştur')),
    body: SafeArea(
      child: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const Text(
              'Çalışma yolculuğunu başlat',
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 8),
            const Text(
              'Hedefini seç; TWM günlük planını buna göre oluştursun.',
              style: TextStyle(color: Color(0xFF64707C)),
            ),
            const SizedBox(height: 28),
            TextFormField(
              controller: _name,
              decoration: const InputDecoration(
                labelText: 'Adın',
                prefixIcon: Icon(Icons.person_outline),
              ),
              validator: (value) =>
                  (value?.trim().length ?? 0) < 2 ? 'Adını gir.' : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _email,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'E-posta',
                prefixIcon: Icon(Icons.mail_outline),
              ),
              validator: (value) => (value?.contains('@') ?? false)
                  ? null
                  : 'Geçerli bir e-posta gir.',
            ),
            const SizedBox(height: 24),
            const Text(
              'Günlük soru hedefin',
              style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
            ),
            const SizedBox(height: 8),
            SegmentedButton<int>(
              segments: const [
                ButtonSegment(value: 10, label: Text('10')),
                ButtonSegment(value: 20, label: Text('20')),
                ButtonSegment(value: 40, label: Text('40')),
              ],
              selected: {_goal},
              onSelectionChanged: (value) =>
                  setState(() => _goal = value.first),
            ),
            const SizedBox(height: 32),
            FilledButton(
              onPressed: _submit,
              child: const Text('Hesabımı oluştur'),
            ),
            const SizedBox(height: 12),
            const Text(
              'Bu ilk sürümde hesabın cihazında saklanır. Gerçek e-posta/şifre doğrulaması backend aşamasında eklenecektir.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Color(0xFF77818B)),
            ),
          ],
        ),
      ),
    ),
  );
}

class SignInScreen extends StatefulWidget {
  const SignInScreen({
    super.key,
    required this.store,
    required this.onSignedIn,
  });
  final LocalAccountStore store;
  final ValueChanged<TwmAccount> onSignedIn;
  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _email = TextEditingController();
  String? _error;
  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final account = await widget.store.signIn(_email.text.trim());
    if (account == null) {
      setState(
        () => _error = 'Bu cihazda bu e-postayla oluşturulmuş hesap yok.',
      );
      return;
    }
    widget.onSignedIn(account);
    if (mounted) Navigator.of(context).popUntil((route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Giriş yap')),
    body: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Tekrar hoş geldin',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 8),
          const Text(
            'Cihazında oluşturduğun hesabın e-postasını yaz.',
            style: TextStyle(color: Color(0xFF64707C)),
          ),
          const SizedBox(height: 30),
          TextField(
            controller: _email,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              labelText: 'E-posta',
              errorText: _error,
              prefixIcon: const Icon(Icons.mail_outline),
            ),
          ),
          const SizedBox(height: 20),
          FilledButton(onPressed: _submit, child: const Text('Devam et')),
        ],
      ),
    ),
  );
}

class LearningShell extends StatefulWidget {
  const LearningShell({
    super.key,
    required this.account,
    required this.onSignOut,
  });
  final TwmAccount account;
  final Future<void> Function() onSignOut;
  @override
  State<LearningShell> createState() => _LearningShellState();
}

class _LearningShellState extends State<LearningShell> {
  int _tab = 0;
  int _solved = 0;
  int _correct = 0;

  String get _todayKey {
    final now = DateTime.now();
    return '${widget.account.email.toLowerCase()}.${now.year}-${now.month}-${now.day}';
  }

  @override
  void initState() {
    super.initState();
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _solved = prefs.getInt('twm.progress.$_todayKey.solved') ?? 0;
      _correct = prefs.getInt('twm.progress.$_todayKey.correct') ?? 0;
    });
  }

  Future<void> _saveProgress() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('twm.progress.$_todayKey.solved', _solved);
    await prefs.setInt('twm.progress.$_todayKey.correct', _correct);
  }

  void _openQuiz(QuizSubject subject) {
    Navigator.of(context)
        .push<int>(
          MaterialPageRoute(
            builder: (_) => QuizSessionScreen(
              subject: subject,
              accountEmail: widget.account.email,
            ),
          ),
        )
        .then((correct) {
          if (correct != null && mounted) {
            setState(() {
              _solved += quizQuestionsFor(subject).length;
              _correct += correct;
            });
            _saveProgress();
          }
        });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      DashboardTab(
        account: widget.account,
        solved: _solved,
        correct: _correct,
        onQuiz: _openQuiz,
        onMindMap: () => setState(() => _tab = 1),
      ),
      MindMapTab(onQuiz: _openQuiz, accountEmail: widget.account.email),
      QuizLibraryTab(onQuiz: _openQuiz, accountEmail: widget.account.email),
      ProfileTab(account: widget.account, onSignOut: widget.onSignOut),
    ];
    return Scaffold(
      body: SafeArea(child: pages[_tab]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (value) => setState(() => _tab = value),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Ana sayfa',
          ),
          NavigationDestination(
            icon: Icon(Icons.account_tree_outlined),
            selectedIcon: Icon(Icons.account_tree_rounded),
            label: 'Harita',
          ),
          NavigationDestination(
            icon: Icon(Icons.quiz_outlined),
            selectedIcon: Icon(Icons.quiz_rounded),
            label: 'Quiz',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}

class DashboardTab extends StatelessWidget {
  const DashboardTab({
    super.key,
    required this.account,
    required this.solved,
    required this.correct,
    required this.onQuiz,
    required this.onMindMap,
  });
  final TwmAccount account;
  final int solved;
  final int correct;
  final ValueChanged<QuizSubject> onQuiz;
  final VoidCallback onMindMap;
  @override
  Widget build(BuildContext context) {
    final progress = (solved / account.dailyGoal).clamp(0.0, 1.0);
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
      children: [
        Row(
          children: [
            const _BrandMark(size: 42),
            const SizedBox(width: 10),
            const Expanded(
              child: Text(
                'TWM',
                style: TextStyle(fontSize: 21, fontWeight: FontWeight.w900),
              ),
            ),
            CircleAvatar(
              backgroundColor: const Color(0xFFF3E0E5),
              child: Text(
                account.name.substring(0, 1).toUpperCase(),
                style: const TextStyle(
                  color: AppTheme.primary,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Text(
          'Merhaba, ${account.name} 👋',
          style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w900),
        ),
        const Text(
          'Bugün ne öğrenmek istersin?',
          style: TextStyle(color: Color(0xFF687482), fontSize: 15),
        ),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppTheme.primary,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(
                    Icons.local_fire_department_rounded,
                    color: Color(0xFFFFD278),
                  ),
                  SizedBox(width: 8),
                  Text(
                    'Günlük hedef',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                '$solved / ${account.dailyGoal} soru',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 9,
                  color: const Color(0xFFFFD278),
                  backgroundColor: const Color(0x44FFFFFF),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Doğruluk oranı: %${solved == 0 ? 0 : correct * 100 ~/ solved}',
                style: const TextStyle(color: Color(0xFFF5DCE3)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 26),
        const Text(
          'Kaldığın yerden devam et',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 12),
        _ActionTile(
          icon: Icons.account_tree_rounded,
          color: AppTheme.primary,
          title: 'Kurtuluş Savaşı zihin haritası',
          subtitle: 'Cepheler · antlaşmalar · önemli kişiler',
          action: 'Haritayı aç',
          onTap: onMindMap,
        ),
        const SizedBox(height: 12),
        _ActionTile(
          icon: Icons.quiz_rounded,
          color: AppTheme.sky,
          title: 'Hızlı genel kültür tekrarı',
          subtitle: '3 soru · yaklaşık 2 dakika',
          action: 'Çöz',
          onTap: () => onQuiz(QuizSubject.generalCulture),
        ),
        const SizedBox(height: 27),
        const Text(
          'Dersler',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 10),
        ...QuizSubject.values.map(
          (subject) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: SubjectTile(subject: subject, onTap: () => onQuiz(subject)),
          ),
        ),
      ],
    );
  }
}

class MindMapTab extends StatelessWidget {
  const MindMapTab({
    super.key,
    required this.onQuiz,
    required this.accountEmail,
  });
  final ValueChanged<QuizSubject> onQuiz;
  final String accountEmail;
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(20),
    children: [
      const Text(
        'Zihin haritaları',
        style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900),
      ),
      const SizedBox(height: 7),
      const Text(
        'Konuları bağlantılarıyla gör, sonra kendini ölç.',
        style: TextStyle(color: Color(0xFF687482)),
      ),
      const SizedBox(height: 22),
      FilledButton.icon(
        onPressed: () => Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => SourceLibraryScreen(accountEmail: accountEmail),
          ),
        ),
        icon: const Icon(Icons.library_books_outlined),
        label: const Text('Kaynaklarım'),
      ),
      const SizedBox(height: 10),
      OutlinedButton.icon(
        onPressed: () => Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (_) => const GeographyMapScreen())),
        icon: const Icon(Icons.map_outlined),
        label: const Text('Türkiye coğrafya haritası'),
      ),
      const SizedBox(height: 20),
      Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: const Color(0xFFF5E8EB),
          borderRadius: BorderRadius.circular(22),
        ),
        child: const Row(
          children: [
            Icon(Icons.account_tree_rounded, color: AppTheme.primary, size: 34),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                'Kurtuluş Savaşı',
                style: TextStyle(fontSize: 19, fontWeight: FontWeight.w900),
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 12),
      const _MapNode(
        title: 'Başlangıç',
        items: [
          'Mondros Ateşkes Antlaşması',
          'İşgaller',
          'Mustafa Kemal’in Samsun’a çıkışı',
        ],
      ),
      const _MapNode(
        title: 'Cepheler',
        items: ['Doğu Cephesi', 'Güney Cephesi', 'Batı Cephesi'],
      ),
      const _MapNode(
        title: 'Antlaşmalar',
        items: [
          'Gümrü Antlaşması',
          'Mudanya Ateşkesi',
          'Lozan Barış Antlaşması',
        ],
      ),
      const _MapNode(
        title: 'Sonuçlar',
        items: ['Saltanatın kaldırılması', 'Cumhuriyetin ilanı'],
      ),
      const SizedBox(height: 15),
      FilledButton.icon(
        onPressed: () => onQuiz(QuizSubject.history),
        icon: const Icon(Icons.play_arrow_rounded),
        label: const Text('Bu konudan quiz çöz'),
      ),
    ],
  );
}

class QuizLibraryTab extends StatelessWidget {
  const QuizLibraryTab({
    super.key,
    required this.onQuiz,
    required this.accountEmail,
  });
  final ValueChanged<QuizSubject> onQuiz;
  final String accountEmail;
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(20),
    children: [
      const Text(
        'Quiz merkezi',
        style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900),
      ),
      const SizedBox(height: 7),
      const Text(
        'Konu seç, çöz, yanlışlarını tekrar et.',
        style: TextStyle(color: Color(0xFF687482)),
      ),
      const SizedBox(height: 22),
      ...QuizSubject.values.map(
        (subject) => Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: SubjectTile(subject: subject, onTap: () => onQuiz(subject)),
        ),
      ),
      const SizedBox(height: 14),
      const Text(
        'Tekrar alanı',
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
      ),
      const SizedBox(height: 10),
      InkWell(
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => ReviewBookScreen(accountEmail: accountEmail),
          ),
        ),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFFE8F2F8),
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Row(
            children: [
              Icon(Icons.replay_rounded, color: AppTheme.sky),
              SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Yanlış defteri',
                      style: TextStyle(fontWeight: FontWeight.w900),
                    ),
                    Text(
                      'Yanlış cevapların burada birikecek.',
                      style: TextStyle(fontSize: 12, color: Color(0xFF5C6E7D)),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded),
            ],
          ),
        ),
      ),
    ],
  );
}

class ReviewBookScreen extends StatefulWidget {
  const ReviewBookScreen({super.key, required this.accountEmail});
  final String accountEmail;
  @override
  State<ReviewBookScreen> createState() => _ReviewBookScreenState();
}

class _ReviewBookScreenState extends State<ReviewBookScreen> {
  List<String> _items = [];
  String get _key => 'twm.review.${widget.accountEmail.toLowerCase()}';
  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    if (mounted) setState(() => _items = prefs.getStringList(_key) ?? []);
  }

  Future<void> _remove(int index) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() => _items.removeAt(index));
    await prefs.setStringList(_key, _items);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Yanlış defteri')),
    body: _items.isEmpty
        ? const Center(child: Text('Henüz deftere eklenmiş soru yok.'))
        : ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: _items.length,
            itemBuilder: (_, index) => Card(
              child: ListTile(
                title: Text(_items[index]),
                isThreeLine: true,
                trailing: IconButton(
                  tooltip: 'Defterden çıkar',
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () => _remove(index),
                ),
              ),
            ),
          ),
  );
}

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key, required this.account, required this.onSignOut});
  final TwmAccount account;
  final Future<void> Function() onSignOut;
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(20),
    children: [
      const Text(
        'Profilim',
        style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900),
      ),
      const SizedBox(height: 24),
      Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: const Color(0xFFF3E0E5),
              child: Text(
                account.name.substring(0, 1).toUpperCase(),
                style: const TextStyle(
                  fontSize: 24,
                  color: AppTheme.primary,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    account.name,
                    style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  Text(
                    account.email,
                    style: const TextStyle(color: Color(0xFF69737D)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 20),
      _ProfileRow(
        icon: Icons.flag_outlined,
        title: 'Günlük hedef',
        trailing: '${account.dailyGoal} soru',
      ),
      _ProfileRow(
        icon: Icons.workspace_premium_outlined,
        title: 'Rozetler',
        trailing: 'Yakında',
      ),
      _ProfileRow(
        icon: Icons.settings_outlined,
        title: 'Ayarlar',
        trailing: '',
      ),
      const SizedBox(height: 18),
      OutlinedButton.icon(
        onPressed: onSignOut,
        style: OutlinedButton.styleFrom(
          foregroundColor: const Color(0xFFB13A45),
          side: const BorderSide(color: Color(0xFFB13A45)),
          minimumSize: const Size.fromHeight(52),
        ),
        icon: const Icon(Icons.logout_rounded),
        label: const Text('Çıkış yap'),
      ),
    ],
  );
}

class SubjectTile extends StatelessWidget {
  const SubjectTile({super.key, required this.subject, required this.onTap});
  final QuizSubject subject;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Material(
    color: Colors.white,
    borderRadius: BorderRadius.circular(18),
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: subject.tint,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(subject.icon, color: subject.color),
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    subject.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  Text(
                    subject.description,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF747F89),
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios_rounded, size: 15),
          ],
        ),
      ),
    ),
  );
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
    required this.action,
    required this.onTap,
  });
  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final String action;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Row(
      children: [
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: color.withValues(alpha: .12),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(icon, color: color),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
              const SizedBox(height: 3),
              Text(
                subtitle,
                style: const TextStyle(fontSize: 12, color: Color(0xFF717C86)),
              ),
            ],
          ),
        ),
        TextButton(onPressed: onTap, child: Text(action)),
      ],
    ),
  );
}

class _MapNode extends StatelessWidget {
  const _MapNode({required this.title, required this.items});
  final String title;
  final List<String> items;
  @override
  Widget build(BuildContext context) => Card(
    child: ExpansionTile(
      leading: const Icon(Icons.circle, color: AppTheme.primary, size: 16),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
      children: items
          .map(
            (item) => ListTile(
              leading: const Icon(
                Icons.subdirectory_arrow_right_rounded,
                size: 19,
              ),
              title: Text(item),
            ),
          )
          .toList(),
    ),
  );
}

class _ProfileRow extends StatelessWidget {
  const _ProfileRow({
    required this.icon,
    required this.title,
    required this.trailing,
  });
  final IconData icon;
  final String title;
  final String trailing;
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 9),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
    ),
    child: Row(
      children: [
        Icon(icon, color: AppTheme.primary),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w800),
          ),
        ),
        Text(trailing, style: const TextStyle(color: Color(0xFF6D7780))),
        const SizedBox(width: 5),
        const Icon(Icons.chevron_right_rounded),
      ],
    ),
  );
}

class _BrandMark extends StatelessWidget {
  const _BrandMark({required this.size});
  final double size;
  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      color: AppTheme.primary,
      borderRadius: BorderRadius.circular(size * .28),
    ),
    child: Center(
      child: Text(
        'T',
        style: TextStyle(
          color: Colors.white,
          fontSize: size * .58,
          fontWeight: FontWeight.w900,
        ),
      ),
    ),
  );
}
