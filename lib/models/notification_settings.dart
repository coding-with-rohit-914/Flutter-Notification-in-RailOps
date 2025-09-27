class NotificationSettings {
  final String selectedSound;
  final double volume;
  final bool isEnabled;

  NotificationSettings({
    required this.selectedSound,
    required this.volume,
    required this.isEnabled,
  });

  NotificationSettings copyWith({
    String? selectedSound,
    double? volume,
    bool? isEnabled,
  }) {
    return NotificationSettings(
      selectedSound: selectedSound ?? this.selectedSound,
      volume: volume ?? this.volume,
      isEnabled: isEnabled ?? this.isEnabled,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'selectedSound': selectedSound,
      'volume': volume,
      'isEnabled': isEnabled,
    };
  }

  factory NotificationSettings.fromMap(Map<String, dynamic> map) {
    return NotificationSettings(
      selectedSound: map['selectedSound'] ?? 'alarm1.mp3',
      volume: map['volume']?.toDouble() ?? 0.5,
      isEnabled: map['isEnabled'] ?? true,
    );
  }
}
