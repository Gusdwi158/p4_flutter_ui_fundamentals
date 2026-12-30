import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

const String studentName = 'I Kadek Agus Dwi Adnyana';
const String studentId = '2415051076';

typedef JsonMap = Map<String, dynamic>;
typedef StudentFuture = Future<JsonMap>;

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late StudentFuture studentDataFuture;

  @override
  void initState() {
    super.initState();
    studentDataFuture = loadStudentData();
  }

  void retryLoad() {
    setState(() {
      studentDataFuture = loadStudentData();
    });
  }

  StudentFuture loadStudentData() async {
    final rawJson = await rootBundle.loadString(
      'assets/data/student_data.json',
    );
    final decoded = jsonDecode(rawJson);
    if (decoded is! Map) {
      throw const FormatException('Root JSON harus berupa objek.');
    }
    return JsonMap.from(decoded);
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

  JsonMap toJsonMap(Object? source) {
    if (source is Map) {
      return JsonMap.from(source);
    }
    return <String, dynamic>{};
  }

  List<JsonMap> toJsonList(Object? source) {
    if (source is! List) {
      return <JsonMap>[];
    }
    final result = <JsonMap>[];
    for (final item in source) {
      if (item is Map) {
        result.add(JsonMap.from(item));
      }
    }
    return result;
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
        appBar: AppBar(
          title: const Text('Flutter UI Fundamentals'),
          actions: [
            IconButton(
              tooltip: 'Muat ulang JSON',
              onPressed: retryLoad,
              icon: const Icon(Icons.refresh),
            ),
          ],
        ),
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
                      return const Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            CircularProgressIndicator(),
                            SizedBox(height: 12),
                            Text('Memuat student_data.json...'),
                          ],
                        ),
                      );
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
                                ElevatedButton.icon(
                                  onPressed: retryLoad,
                                  icon: const Icon(Icons.refresh),
                                  label: const Text('Coba Lagi'),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }

                    final data = toJsonMap(snapshot.data);
                    final student = toJsonMap(data['student']);
                    final stats = toJsonList(data['stats']);
                    final topics = toJsonList(data['topics']);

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
                          if (stats.isNotEmpty)
                            Row(
                              children: [
                                for (int i = 0; i < stats.length; i++) ...[
                                  if (i > 0) const SizedBox(width: 8),
                                  buildStatCard(
                                    '${stats[i]['value'] ?? ''}',
                                    '${stats[i]['label'] ?? ''}',
                                    resolveIcon(stats[i]['icon'] as String?),
                                  ),
                                ],
                              ],
                            ),
                          const SizedBox(height: 14),
                          const GreetingCard(),
                          const SizedBox(height: 14),
                          const Text(
                            'Daftar Topik (JSON + Validasi State)',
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
                          if (topics.isEmpty)
                            const Card(
                              child: Padding(
                                padding: EdgeInsets.all(16),
                                child: Text(
                                  'Belum ada data topik di student_data.json.',
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            )
                          else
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
                                      subtitle: Text(
                                        '${item['subtitle'] ?? ''}',
                                      ),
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
