class Visit {
  Visit({required this.id, required this.shopName, required this.outcome, required this.note, required this.createdAt, this.synced = false, this.attempts = 0});
  final String id, shopName, outcome, note;
  final DateTime createdAt;
  bool synced;
  int attempts;
  Map<String, dynamic> toJson() => {'id':id,'shopName':shopName,'outcome':outcome,'note':note,'createdAt':createdAt.toIso8601String(),'synced':synced,'attempts':attempts};
  factory Visit.fromJson(Map<String, dynamic> j) => Visit(id:j['id'],shopName:j['shopName'],outcome:j['outcome'],note:j['note'],createdAt:DateTime.parse(j['createdAt']),synced:j['synced'] ?? false,attempts:j['attempts'] ?? 0);
}
