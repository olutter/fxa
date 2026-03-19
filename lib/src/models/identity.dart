part of '../../fxa.dart';

class Identity {
  const Identity({
    required this.mobile,
    required this.nationalId,
    required this.birthDate,
    required this.completed,
    required this.retryCount,
    required this.retryRemainingCount,
  });

  factory Identity.fromJson(Map<String, dynamic> json) {
    final String? mobile = json['mobile'];
    final String? nationalId = json['nationalId'];
    final String? birthDate = json['birthDate'];
    final bool? completed = json['completed'];
    final int retryCount = json['retryCount'];
    final int retryRemainingCount = json['retryRemainingCount'];

    return Identity(
      mobile: mobile,
      nationalId: nationalId,
      birthDate: birthDate,
      completed: completed ?? false,
      retryCount: retryCount,
      retryRemainingCount: retryRemainingCount,
    );
  }

  final String? mobile;
  final String? nationalId;
  final String? birthDate;
  final bool completed;
  final int retryCount;
  final int retryRemainingCount;

  Map<String, dynamic> toJson() {
    return {
      'mobile': mobile,
      'nationalId': nationalId,
      'birthDate': birthDate,
      'completed': completed,
    };
  }

  @override
  String toString() {
    return _jsonEncoder.convert(toJson());
  }
}
