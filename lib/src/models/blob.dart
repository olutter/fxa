part of '../../fxa.dart';

class Blob {
  const Blob({
    required this.id,
    required this.createdAt,
    required this.name,
    required this.duration,
    required this.children,
  });

  factory Blob.fromJson(Map<String, dynamic> json) {
    final String blobId = json['id'];
    final String createdAt = json['createdAt'];
    final String name = json['name'];
    final double duration = json['duration'];
    final children = List<Map<String, dynamic>>.from(json['children']);

    return Blob(
      id: blobId,
      createdAt: createdAt,
      name: name,
      duration: duration,
      children: fromJsonArray(children),
    );
  }

  static List<Blob> fromJsonArray(List<Map<String, dynamic>> json) {
    final list = json.map((e) => Blob.fromJson(e)).toList();

    return list;
  }

  final String id;
  final String createdAt;
  final String name;
  final double duration;
  final List<Blob> children;

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "createdAt": createdAt,
      "name": name,
      "duration": duration,
      "children": children,
    };
  }
}
