part of '../fxa.dart';
// ignore_for_file: library_private_types_in_public_api

final fxa = FxaClient();

class FxaClient {
  FxaClient([String baseUrl = 'https://fxaapp.ir'])
      : auth = _Auth._(baseUrl),
        voicechanger = _VoiceChanger._(baseUrl),
        payment = _Payment._(baseUrl),
        account = _Account._(baseUrl),
        task = _Task._(baseUrl),
        blob = _Blob._(baseUrl);

  final _Auth auth;
  final _Account account;
  final _Payment payment;
  final _Blob blob;
  final _VoiceChanger voicechanger;
  final _Task task;
}
