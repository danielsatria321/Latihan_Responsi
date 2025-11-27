class Amiibo {
  final String character;
  final String gameSeries;
  final String head;
  final String image;
  final String name;
  final String tail;
  final String type;
  final String amiiboSeries;

  Amiibo({
    required this.character,
    required this.gameSeries,
    required this.head,
    required this.image,
    required this.name,
    required this.tail,
    required this.type,
    required this.amiiboSeries,
  });

  factory Amiibo.fromJson(Map<String, dynamic> json) {
    return Amiibo(
      character: json['character'] ?? '',
      gameSeries: json['gameSeries'] ?? '',
      head: json['head'] ?? '',
      image: json['image'] ?? '',
      name: json['name'] ?? '',
      tail: json['tail'] ?? '',
      type: json['type'] ?? '',
      amiiboSeries: json['amiiboSeries'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'character': character,
      'gameSeries': gameSeries,
      'head': head,
      'image': image,
      'name': name,
      'tail': tail,
      'type': type,
      'amiiboSeries': amiiboSeries,
    };
  }

  // Unique identifier untuk comparison
  String get id => head + tail;
}
