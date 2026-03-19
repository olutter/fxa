part of '../../fxa.dart';

class Task {
  const Task({
    required this.id,
    required this.queue,
    required this.coins,
    required this.completedAt,
    required this.result,
  });

  factory Task.fromJson(Map<String, dynamic> json) {
    final String id = json['id'];
    final int queue = json['queue'];
    final num coins = json['coins'];
    final String? completedAt = json['completedAt'];
    final Map? result = json['result'];

    return Task(
      id: id,
      queue: queue,
      coins: coins.toDouble(),
      completedAt: _parseDateTime(completedAt),
      result: result == null ? null : Map<String, Object>.from(result),
    );
  }

  final String id;
  final int queue;
  final double coins;
  final DateTime? completedAt;
  final Map<String, Object>? result;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'queue': queue,
      'coins': coins,
      'completedAt': completedAt,
      'result': result,
    };
  }

  @override
  String toString() {
    return _jsonEncoder.convert(toJson());
  }
}
