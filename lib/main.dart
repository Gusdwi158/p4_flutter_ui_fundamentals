import 'package:flutter/material.dart';

const studentName = 'I Kadek Agus Dwi Adnyana';
const studentId = '2415051076';
void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  Widget stat(String v, String l, IconData ic) => Expanded(
    child: Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Icon(ic),
            const SizedBox(height: 6),
            Text(v, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(l),
          ],
        ),
      ),
    ),
  );
  @override
  Widget build(BuildContext context) {
    final topics = [
      {'title': 'Git & GitHub', 'subtitle': 'Version control', 'done': true},
      {
        'title': 'Dart Fundamentals',
        'subtitle': 'Language basics',
        'done': true,
      },
      {
        'title': 'Flutter UI Fundamentals',
        'subtitle': 'Widgets & layout',
        'done': false,
      },
      {'title': ' - ', 'subtitle': 'Pemilik aplikasi', 'done': false},
    ];
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: ' - ',
      home: Scaffold(
        appBar: AppBar(title: const Text('Flutter UI Fundamentals')),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(' - ', style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            children: [
                              CircleAvatar(
                                radius: 46,
                                backgroundImage: const AssetImage(
                                  'assets/images/profile.jpg',
                                ),
                                onBackgroundImageError: (_, _) {},
                                child: const SizedBox.shrink(),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                studentName,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(studentId, textAlign: TextAlign.center),
                              const SizedBox(height: 8),
                              const Text(
                                'Tertarik pada pengembangan aplikasi mobile, UI/UX interaktif, dan integrasi data.',
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 10),
                              const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.phone_android, size: 18),
                                  SizedBox(width: 6),
                                  Text('Mobile Programming Student'),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.blue.shade50,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.blue.shade200),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Ringkasan Fokus',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text('Flutter UI & Layout'),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          stat('8', 'Widget', Icons.widgets),
                          const SizedBox(width: 8),
                          stat('4', 'Layout', Icons.view_quilt),
                          const SizedBox(width: 8),
                          stat('1', 'State', Icons.sync),
                        ],
                      ),
                      const SizedBox(height: 12),
                      const GreetingCard(),
                      const SizedBox(height: 12),
                      const Text(
                        'Daftar Topik (Collection Dart)',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(
                        height: 260,
                        child: ListView.builder(
                          itemCount: topics.length,
                          itemBuilder: (c, i) {
                            final t = topics[i];
                            return ListTile(
                              leading: Icon(
                                t['done'] == true
                                    ? Icons.check_circle
                                    : Icons.circle_outlined,
                              ),
                              title: Text(t['title'] as String),
                              subtitle: Text(t['subtitle'] as String),
                            );
                          },
                        ),
                      ),
                    ],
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

class GreetingCard extends StatefulWidget {
  const GreetingCard({super.key});
  @override
  State<GreetingCard> createState() => _GreetingCardState();
}

class _GreetingCardState extends State<GreetingCard> {
  final ctrl = TextEditingController();
  String msg = 'Belum ada pesan';
  @override
  void dispose() {
    ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(' - ', style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          TextField(
            controller: ctrl,
            decoration: const InputDecoration(
              labelText: 'Tulis catatan atau sapaan',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () => setState(() {
              final s = ctrl.text.trim();
              msg = s.isEmpty ? 'Input masih kosong' : s;
            }),
            child: const Text('Tampilkan'),
          ),
          const SizedBox(height: 10),
          Text('Hasil: '),
        ],
      ),
    ),
  );
}
