class SavingEntry {
  final int id;
  final String goalTitle;
  final int depositAmount;
  final double latitude;
  final double longitude;
  final String notes;
  final bool isSimulated;

  SavingEntry({
    required this.id,
    required this.goalTitle,
    required this.depositAmount,
    this.latitude = 0.0,
    this.longitude = 0.0,
    this.notes = '',
    this.isSimulated = false,
  });

  /// Mendukung JSON dari API /posts (title, tanpa depositAmount)
  /// maupun JSON lokal (savings.json).
  factory SavingEntry.fromJson(Map<String, dynamic> json) {
    final id = (json['id'] as num).toInt();
    final hasAmount = json['depositAmount'] != null;
    return SavingEntry(
      id: id,
      goalTitle: (json['goalTitle'] ?? json['title'] ?? '') as String,
      depositAmount:
          hasAmount ? (json['depositAmount'] as num).toInt() : id * 15000,
      latitude: (json['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 0.0,
      notes: (json['notes'] ?? json['body'] ?? '') as String,
      isSimulated: (json['isSimulated'] as bool?) ?? !hasAmount,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'goalTitle': goalTitle,
        'depositAmount': depositAmount,
        'latitude': latitude,
        'longitude': longitude,
        'notes': notes,
        'isSimulated': isSimulated,
      };
}

int totalSavings(List<SavingEntry> list) =>
    list.fold(0, (sum, e) => sum + e.depositAmount);

int remainingTarget(List<SavingEntry> list, {int target = 1000000}) {
  final r = target - totalSavings(list);
  return r < 0 ? 0 : r;
}

double progressPercent(List<SavingEntry> list, {int target = 1000000}) {
  final p = totalSavings(list) / target * 100;
  return p > 100 ? 100 : p;
}
