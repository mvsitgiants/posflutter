class AppSettings {
  final String key;
  final String value;

  AppSettings({
    required this.key,
    required this.value,
  });

  Map<String, dynamic> toJson() {
    return {
      'key': key,
      'value': value,
    };
  }

  factory AppSettings.fromJson(Map<String, dynamic> json) {
    return AppSettings(
      key: json['key'] as String,
      value: json['value'] as String,
    );
  }

  static Map<String, String> toMap(List<AppSettings> settings) {
    return Map.fromEntries(
      settings.map((s) => MapEntry(s.key, s.value)),
    );
  }

  static List<AppSettings> fromMap(Map<String, String> map) {
    return map.entries
        .map((entry) => AppSettings(key: entry.key, value: entry.value))
        .toList();
  }
}
