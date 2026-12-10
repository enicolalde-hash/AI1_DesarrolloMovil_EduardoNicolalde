enum TravelStatus {
  planned('Por visitar'),
  visited('Visitado');

  const TravelStatus(this.label);

  final String label;
}

class TravelEntry {
  final String id;
  final String destination;
  final String notes;
  final TravelStatus status;
  final DateTime createdAt;

  const TravelEntry({
    required this.id,
    required this.destination,
    required this.notes,
    required this.status,
    required this.createdAt,
  });

  // Prepara una entrada para su futuro almacenamiento local.
  Map<String, dynamic> toJson() => {
    'id': id,
    'destination': destination,
    'notes': notes,
    'status': status.name,
    'createdAt': createdAt.toIso8601String(),
  };

  factory TravelEntry.fromJson(Map<String, dynamic> json) {
    return TravelEntry(
      id: json['id'] as String,
      destination: json['destination'] as String,
      notes: json['notes'] as String,
      status: TravelStatus.values.byName(json['status'] as String),
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }
}
