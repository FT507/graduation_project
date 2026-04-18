import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class RecentQuickServiceEntry {
  final String icon;
  final String title;
  final DateTime usedAt;

  RecentQuickServiceEntry({
    required this.icon,
    required this.title,
    required this.usedAt,
  });

  Map<String, dynamic> toJson() => {
        'icon': icon,
        'title': title,
        'usedAt': usedAt.millisecondsSinceEpoch,
      };

  factory RecentQuickServiceEntry.fromJson(Map<String, dynamic> json) {
    return RecentQuickServiceEntry(
      icon: json['icon'] as String,
      title: json['title'] as String,
      usedAt: DateTime.fromMillisecondsSinceEpoch(json['usedAt'] as int),
    );
  }
}

class RecentQuickServicesStorage {
  static const _key = 'recent_quick_services';
  static const _maxItems = 30;

  static String normalizeIconKey(String icon) {
    var s = icon.trim();
    if (s.toLowerCase().endsWith('.svg')) {
      s = s.substring(0, s.length - 4);
    }
    return s;
  }

  static Future<List<RecentQuickServiceEntry>> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null || raw.isEmpty) return [];
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) return [];
      final out = <RecentQuickServiceEntry>[];
      for (final e in decoded) {
        if (e is Map) {
          out.add(
            RecentQuickServiceEntry.fromJson(Map<String, dynamic>.from(e)),
          );
        }
      }
      return out;
    } catch (_) {
      return [];
    }
  }

  /// Inserts newest first; same icon+title moves to top with a fresh timestamp.
  static Future<void> addUsage(String iconFileName, String title) async {
    final prefs = await SharedPreferences.getInstance();
    final icon = normalizeIconKey(iconFileName);
    final entries = await load();
    entries.removeWhere((e) => e.icon == icon && e.title == title);
    entries.insert(
      0,
      RecentQuickServiceEntry(
        icon: icon,
        title: title,
        usedAt: DateTime.now(),
      ),
    );
    while (entries.length > _maxItems) {
      entries.removeLast();
    }
    await prefs.setString(
      _key,
      jsonEncode(entries.map((e) => e.toJson()).toList()),
    );
  }

  static Future<void> remove(RecentQuickServiceEntry entry) async {
    final prefs = await SharedPreferences.getInstance();
    final entries = await load();
    entries.removeWhere(
      (e) =>
          e.icon == entry.icon &&
          e.title == entry.title &&
          e.usedAt.millisecondsSinceEpoch ==
              entry.usedAt.millisecondsSinceEpoch,
    );
    await prefs.setString(
      _key,
      jsonEncode(entries.map((e) => e.toJson()).toList()),
    );
  }
}
