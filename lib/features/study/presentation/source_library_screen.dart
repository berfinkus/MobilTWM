import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SourceLibraryScreen extends StatefulWidget {
  const SourceLibraryScreen({super.key, required this.accountEmail});
  final String accountEmail;
  @override
  State<SourceLibraryScreen> createState() => _SourceLibraryScreenState();
}

class _SourceLibraryScreenState extends State<SourceLibraryScreen> {
  List<Map<String, String>> _sources = [];
  String get _key => 'twm.sources.${widget.accountEmail.toLowerCase()}';
  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final items = (prefs.getStringList(_key) ?? [])
        .map((e) => Map<String, String>.from(jsonDecode(e) as Map))
        .toList();
    if (mounted) setState(() => _sources = items);
  }

  Future<void> _add() async {
    final result = await Navigator.of(context).push<Map<String, String>>(
      MaterialPageRoute(builder: (_) => const _SourceEditor()),
    );
    if (result == null) return;
    final prefs = await SharedPreferences.getInstance();
    final existing = prefs.getStringList(_key) ?? [];
    existing.add(jsonEncode(result));
    await prefs.setStringList(_key, existing);
    await _load();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Kaynaklarım')),
    floatingActionButton: FloatingActionButton.extended(
      onPressed: _add,
      icon: const Icon(Icons.add),
      label: const Text('Metin ekle'),
    ),
    body: _sources.isEmpty
        ? const Center(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Text(
                'Henüz kaynak yok. Metnini ekleyerek çalışma kütüphaneni oluşturabilirsin.',
                textAlign: TextAlign.center,
              ),
            ),
          )
        : ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: _sources.length,
            itemBuilder: (context, index) {
              final item = _sources[index];
              return Card(
                child: ListTile(
                  leading: const Icon(Icons.description_outlined),
                  title: Text(item['title']!),
                  subtitle: const Text('Kaydedilmiş metin'),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => Scaffold(
                        appBar: AppBar(title: Text(item['title']!)),
                        body: ListView(
                          padding: const EdgeInsets.all(20),
                          children: [
                            Text(item['text']!),
                            const SizedBox(height: 24),
                            const Text(
                              'Otomatik özet ve zihin haritası için yapay zekâ bağlantısı henüz kurulmadı.',
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
  );
}

class _SourceEditor extends StatefulWidget {
  const _SourceEditor();
  @override
  State<_SourceEditor> createState() => _SourceEditorState();
}

class _SourceEditorState extends State<_SourceEditor> {
  final _title = TextEditingController();
  final _text = TextEditingController();
  @override
  void dispose() {
    _title.dispose();
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Kaynak ekle')),
    body: ListView(
      padding: const EdgeInsets.all(20),
      children: [
        TextField(
          controller: _title,
          decoration: const InputDecoration(labelText: 'Kaynak adı'),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: _text,
          minLines: 8,
          maxLines: 16,
          decoration: const InputDecoration(
            labelText: 'Kaynak metni',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 20),
        FilledButton(
          onPressed: () {
            if (_title.text.trim().isEmpty || _text.text.trim().isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Kaynak adı ve metni gerekli.')),
              );
              return;
            }
            Navigator.pop(context, {
              'title': _title.text.trim(),
              'text': _text.text.trim(),
            });
          },
          child: const Text('Kaydet'),
        ),
      ],
    ),
  );
}
