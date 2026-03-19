part of '../../fxa.dart';

DateTime? _parseDateTime(String? v) {
  if (v == null || v.isEmpty) {
    return null;
  }

  return DateTime.tryParse(v);
}

String get _authorization {
  //
  final jwt = web.window.localStorage.getItem('JWT');

  if (jwt != null && jwt.isNotEmpty) {
    return 'Bearer $jwt';
  }

  return '';
}

final _jsonEncoder = JsonEncoder.withIndent(' ');
