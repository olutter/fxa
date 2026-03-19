part of '../../fxa.dart';

class Character {
  const Character({
    required this.id,
    required this.name,
    required this.isMale,
    required this.sampleUrl,
    required this.imageUrl,
    required this.epoch,
    required this.emoji,
    required this.coefficient,
    required this.output,
    required this.access,
  });

  factory Character.fromJson(Map<String, dynamic> json) {
    final String id = json['id'];
    final String name = json['name'];
    final bool isMale = json['isMale'];
    final String sampleUrl = json['sampleUrl'];
    final String imageUrl = json['imageUrl'];
    final int epoch = json['epoch'];
    final String? emoji = json['emoji'];
    final int coefficient = json['coefficient'];
    final String output = json['output'];
    final String access = json['access'];

    return Character(
      id: id,
      name: name,
      isMale: isMale,
      sampleUrl: sampleUrl,
      imageUrl: imageUrl,
      epoch: epoch,
      emoji: emoji,
      coefficient: coefficient,
      output: output,
      access: access,
    );
  }

  static List<Character> fromJsonArray(List<Map<String, dynamic>> json) {
    final list = json.map((e) => Character.fromJson(e)).toList();

    return list;
  }

  final String id;
  final String name;
  final bool isMale;
  final String sampleUrl;
  final String imageUrl;
  final int epoch;
  final String? emoji;
  final int coefficient;
  final String output;
  final String access;

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "isMale": isMale,
      "sampleUrl": sampleUrl,
      "imageUrl": imageUrl,
      "epoch": epoch,
      "emoji": emoji,
      "coefficient": coefficient,
      "output": output,
      "access": access,
    };
  }

  @override
  String toString() {
    return _jsonEncoder.convert(toJson());
  }
}
