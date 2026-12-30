import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

const String studentName = 'I Kadek Agus Dwi Adnyana';
const String studentId = '2415051076';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late Future studentDataFuture;

  @override
  void initState() {
    super.initState();
    studentDataFuture = loadStudentData();
  }

  Future loadStudentData() async {
    final rawJson = await rootBundle.loadString(
      'assets/data/student_data.json',
    );
    final decoded = jsonDecode(rawJson);
    if (decoded is Map<String, dynamic>) return decoded;
    throw const FormatException('Format JSON student_data.json tidak valid');
  }

  IconData resolveIcon(String? key) {
    switch (key) {
      case 'widgets':
        return Icons.widgets;
      case 'view_quilt':
        return Icons.view_quilt;
      case 'sync':
        return Icons.sync;
      default:
        return Icons.analytics;
    }
  }

  Widget buildStatCard(String value, String label, IconData icon) {
    return Expanded(
      child: Card(
        elevation: 1.5,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Icon(icon),
              const SizedBox(height: 6),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(label),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter UI Fundamentals - $studentId',
      home: Scaffold(
        appBar: AppBar(title: const Text('Flutter UI Fundamentals')),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                '$studentId - $studentName',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: FutureBuilder(
                  future: studentDataFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (snapshot.hasError) {
                      return Center(
                        child: Card(
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.error_outline,
                                  color: Colors.red,
                                  size: 36,
                                ),
                                const SizedBox(height: 8),
                                const Text(
                                  'Gagal memuat data JSON',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${snapshot.error}',
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 12),
                                ElevatedButton(
                                  onPressed: () => setState(
                                    () => studentDataFuture = loadStudentData(),
                                  ),
                                  child: const Text('Coba Lagi'),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }

                    final data = snapshot.data ?? <String, dynamic>{};
                    final student =
                        (data['student'] as Map<String, dynamic>?) ??
                        <String, dynamic>{};
                    final rawStats = (data['stats'] as List<dynamic>?) ?? [];
                    final rawTopics = (data['topics'] as List<dynamic>?) ?? [];

                    final name = (student['name'] as String?) ?? studentName;
                    final nim = (student['nim'] as String?) ?? studentId;
                    final bio =
                        (student['bio'] as String?) ??
                        'Tertarik pada pengembangan aplikasi mobile, UI/UX interaktif, dan integrasi data.';
                    final role =
                        (student['role'] as String?) ??
                        'Mobile Programming Student';
                    final focus =
                        (student['focus'] as String?) ?? 'Flutter UI & Layout';
                    final avatar =
                        (student['avatar'] as String?) ??
                        'assets/images/profile.jpg';

                    final topics = rawTopics
                        .whereType()
                        .map((e) => Map<String, dynamic>.from(e))
                        .toList();
                    final completed = topics
                        .where((item) => item['done'] == true)
                        .length;

                    return SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Card(
                            elevation: 2,
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                children: [
                                  CircleAvatar(
                                    radius: 46,
                                    backgroundImage: AssetImage(avatar),
                                    onBackgroundImageError: (_, _) {},
                                    child: const SizedBox.shrink(),
                                  ),
                                  const SizedBox(height: 12),
                                  Text(
                                    name,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    nim,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(fontSize: 15),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    bio,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(fontSize: 13),
                                  ),
                                  const SizedBox(height: 10),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Icon(Icons.phone_android, size: 18),
                                      const SizedBox(width: 6),
                                      Text(role),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 14),
                          Container(
                            margin: const EdgeInsets.symmetric(horizontal: 2),
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: Colors.blue.shade50,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.blue.shade200),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Ringkasan Fokus',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                Text(focus),
                              ],
                            ),
                          ),
                          const SizedBox(height: 14),
                          Row(
                            children: [
                              for (int i = 0; i < rawStats.length; i++) ...[
                                if (i > 0) const SizedBox(width: 8),
                                buildStatCard(
                                  '${(rawStats[i] as Map)['value'] ?? ''}',
                                  '${(rawStats[i] as Map)['label'] ?? ''}',
                                  resolveIcon(
                                    (rawStats[i] as Map)['icon'] as String?,
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 14),
                          const GreetingCard(),
                          const SizedBox(height: 14),
                          const Text(
                            'Daftar Topik (JSON + FutureBuilder)',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '$completed dari ${topics.length} topik selesai',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey.shade700,
                            ),
                          ),
                          const SizedBox(height: 8),
                          SizedBox(
                            height: 300,
                            child: ListView.builder(
                              itemCount: topics.length,
                              itemBuilder: (context, index) {
                                final item = topics[index];
                                final isDone = item['done'] == true;
                                return Card(
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 4,
                                    vertical: 6,
                                  ),
                                  child: ListTile(
                                    leading: Icon(
                                      isDone
                                          ? Icons.check_circle
                                          : Icons.schedule,
                                      color: isDone
                                          ? Colors.green
                                          : Colors.orange,
                                    ),
                                    title: Text('${item['title'] ?? ''}'),
                                    subtitle: Text('${item['subtitle'] ?? ''}'),
                                    trailing: Text(
                                      isDone ? 'Selesai' : 'Belum',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color: isDone
                                            ? Colors.green
                                            : Colors.orange,
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    );
                  },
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
  final TextEditingController controller = TextEditingController();
  String message = 'Belum ada pesan';

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1.5,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              '$studentId - $studentName',
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: 'Tulis catatan atau sapaan',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  final trimmed = controller.text.trim();
                  message = trimmed.isEmpty ? 'Input masih kosong' : trimmed;
                });
              },
              child: const Text('Tampilkan'),
            ),
            const SizedBox(height: 10),
            Text(
              'Hasil: $message',
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}
