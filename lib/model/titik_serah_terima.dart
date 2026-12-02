class TitikSerahTerima {
  const TitikSerahTerima({
    this.id,
    required this.resi,
    required this.lintang,
    required this.bujur,
    required this.ketelitian,
    required this.waktu,
  });

  final int? id;
  final String resi;
  final double lintang;
  final double bujur;
  final double ketelitian;
  final DateTime waktu;

  Map<String, Object?> toMap() => {
    'resi': resi,
    'lintang': lintang,
    'bujur': bujur,
    'ketelitian': ketelitian,
    'waktu': waktu.toIso8601String(),
  };

  factory TitikSerahTerima.fromMap(int id, Map<String, Object?> map) {
    return TitikSerahTerima(
      id: id,
      resi: map['resi']! as String,
      lintang: (map['lintang']! as num).toDouble(),
      bujur: (map['bujur']! as num).toDouble(),
      ketelitian: (map['ketelitian']! as num).toDouble(),
      waktu: DateTime.parse(map['waktu']! as String),
    );
  }
}
