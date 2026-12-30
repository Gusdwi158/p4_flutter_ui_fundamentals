import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'models/student_dashboard_data.dart';
import 'widgets/greeting_card.dart';

const String studentName = 'I Kadek Agus Dwi Adnyana';
const String studentId = '2415051076';

typedef DashboardFuture = Future<StudentDashboardData>;

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late DashboardFuture dashboardFuture;
  String statusFilter = 'all';
  String searchQuery = '';

  @override
  void initState() {
    super.initState();
    dashboardFuture = loadDashboardData();
  }

  void retryLoad() {
    setState(() {
      dashboardFuture = loadDashboardData();
    });
  }

  DashboardFuture loadDashboardData() async {
    final rawJson = await rootBundle.loadString(
      'assets/data/student_data.json',
    );
    final decoded = jsonDecode(rawJson);
    if (decoded is! Map) {
      throw const FormatException('Root JSON harus berupa objek.');
    }
    return StudentDashboardData.fromJson(
      JsonMap.from(decoded),
      fallbackName: studentName,
      fallbackId: studentId,
    );
  }

  IconData resolveIcon(String key) {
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
      title: 'Learning Dashboard - $studentId',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Learning Dashboard'),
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
                  future: dashboardFuture,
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

                    final data = snapshot.data;
                    if (data == null) {
                      return const Center(
                        child: Text('Data dashboard kosong.'),
                      );
                    }

                    final completed = data.completedCount;
                    final total = data.topics.length;
                    final progress = data.progress;

                    final filteredTopics = data.topics.where((item) {
                      if (statusFilter == 'done' && !item.done) return false;
                      if (statusFilter == 'pending' && item.done) return false;
                      final q = searchQuery.trim().toLowerCase();
                      if (q.isEmpty) return true;
                      return item.title.toLowerCase().contains(q) ||
                          item.subtitle.toLowerCase().contains(q);
                    }).toList();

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
                                    backgroundImage: AssetImage(data.avatar),
                                    onBackgroundImageError: (_, _) {},
                                    child: const SizedBox.shrink(),
                                  ),
                                  const SizedBox(height: 12),
                                  Text(
                                    data.name,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    data.nim,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(fontSize: 15),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    data.bio,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(fontSize: 13),
                                  ),
                                  const SizedBox(height: 10),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Icon(Icons.phone_android, size: 18),
                                      const SizedBox(width: 6),
                                      Text(data.role),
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
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text(
                                      'Ringkasan Fokus',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(data.focus),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                LinearProgressIndicator(value: progress),
                                const SizedBox(height: 4),
                                Text(
                                  'Progres: $completed/$total topik (${(progress * 100).round()}%)',
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 14),
                          if (data.stats.isNotEmpty)
                            Row(
                              children: [
                                for (int i = 0; i < data.stats.length; i++) ...[
                                  if (i > 0) const SizedBox(width: 8),
                                  buildStatCard(
                                    data.stats[i].value,
                                    data.stats[i].label,
                                    resolveIcon(data.stats[i].iconKey),
                                  ),
                                ],
                              ],
                            ),
                          const SizedBox(height: 14),
                          const GreetingCard(
                            studentId: studentId,
                            studentName: studentName,
                          ),
                          const SizedBox(height: 14),
                          const Text(
                            'Learning Dashboard — Daftar Topik',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          TextField(
                            onChanged: (value) =>
                                setState(() => searchQuery = value),
                            decoration: const InputDecoration(
                              prefixIcon: Icon(Icons.search),
                              labelText: 'Cari topik atau deskripsi',
                              border: OutlineInputBorder(),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            children: [
                              ChoiceChip(
                                label: Text('Semua ($total)'),
                                selected: statusFilter == 'all',
                                onSelected: (_) =>
                                    setState(() => statusFilter = 'all'),
                              ),
                              ChoiceChip(
                                label: Text('Selesai ($completed)'),
                                selected: statusFilter == 'done',
                                onSelected: (_) =>
                                    setState(() => statusFilter = 'done'),
                              ),
                              ChoiceChip(
                                label: Text('Belum (${total - completed})'),
                                selected: statusFilter == 'pending',
                                onSelected: (_) =>
                                    setState(() => statusFilter = 'pending'),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          if (filteredTopics.isEmpty)
                            const Card(
                              child: Padding(
                                padding: EdgeInsets.all(16),
                                child: Text(
                                  'Tidak ada topik yang cocok dengan filter atau pencarian.',
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            )
                          else
                            SizedBox(
                              height: 300,
                              child: ListView.builder(
                                itemCount: filteredTopics.length,
                                itemBuilder: (context, index) {
                                  final item = filteredTopics[index];
                                  return Card(
                                    margin: const EdgeInsets.symmetric(
                                      horizontal: 4,
                                      vertical: 6,
                                    ),
                                    child: ListTile(
                                      leading: Icon(
                                        item.done
                                            ? Icons.check_circle
                                            : Icons.schedule,
                                        color: item.done
                                            ? Colors.green
                                            : Colors.orange,
                                      ),
                                      title: Text(item.title),
                                      subtitle: Text(item.subtitle),
                                      trailing: Text(
                                        item.done ? 'Selesai' : 'Belum',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          color: item.done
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
