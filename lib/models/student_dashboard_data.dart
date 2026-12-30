typedef JsonMap = Map<String, dynamic>;

class StatItem {
  const StatItem({
    required this.value,
    required this.label,
    required this.iconKey,
  });

  final String value;
  final String label;
  final String iconKey;

  factory StatItem.fromJson(JsonMap json) {
    return StatItem(
      value: '${json['value'] ?? ''}',
      label: '${json['label'] ?? ''}',
      iconKey: '${json['icon'] ?? ''}',
    );
  }
}

class TopicItem {
  const TopicItem({
    required this.title,
    required this.subtitle,
    required this.done,
  });

  final String title;
  final String subtitle;
  final bool done;

  factory TopicItem.fromJson(JsonMap json) {
    return TopicItem(
      title: '${json['title'] ?? ''}',
      subtitle: '${json['subtitle'] ?? ''}',
      done: json['done'] == true,
    );
  }
}

class StudentDashboardData {
  const StudentDashboardData({
    required this.name,
    required this.nim,
    required this.role,
    required this.bio,
    required this.focus,
    required this.avatar,
    required this.stats,
    required this.topics,
  });

  final String name;
  final String nim;
  final String role;
  final String bio;
  final String focus;
  final String avatar;
  final List<StatItem> stats;
  final List<TopicItem> topics;

  int get completedCount => topics.where((item) => item.done).length;

  double get progress => topics.isEmpty ? 0.0 : completedCount / topics.length;

  factory StudentDashboardData.fromJson(
    JsonMap json, {
    required String fallbackName,
    required String fallbackId,
  }) {
    final rawStudent = json['student'];
    final student = rawStudent is Map
        ? JsonMap.from(rawStudent)
        : <String, dynamic>{};

    final stats = <StatItem>[];
    final rawStats = json['stats'];
    if (rawStats is List) {
      for (final item in rawStats) {
        if (item is Map) {
          stats.add(StatItem.fromJson(JsonMap.from(item)));
        }
      }
    }

    final topics = <TopicItem>[];
    final rawTopics = json['topics'];
    if (rawTopics is List) {
      for (final item in rawTopics) {
        if (item is Map) {
          topics.add(TopicItem.fromJson(JsonMap.from(item)));
        }
      }
    }

    return StudentDashboardData(
      name: (student['name'] as String?) ?? fallbackName,
      nim: (student['nim'] as String?) ?? fallbackId,
      role: (student['role'] as String?) ?? 'Mobile Programming Student',
      bio: (student['bio'] as String?) ?? 'Tertarik pada pengembangan aplikasi mobile, UI/UX interaktif, dan integrasi data.',
      focus: (student['focus'] as String?) ?? 'Flutter UI & Layout',
      avatar: (student['avatar'] as String?) ?? 'assets/images/profile.jpg',
      stats: stats,
      topics: topics,
    );
  }
}
