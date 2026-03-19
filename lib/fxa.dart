/// A dart client to interact with FXA AI servers.
library fxa;

// ignore_for_file: library_private_types_in_public_api

import 'dart:convert';
import 'dart:typed_data';
import 'package:web/web.dart' as web;

import 'package:http/http.dart' as http;
part 'src/models/identity.dart';
part 'src/utils/uploader.dart';
part 'src/utils/helpers.dart';

part 'src/services/account.dart';
part 'src/services/auth.dart';
part 'src/services/blob.dart';
part 'src/services/payment.dart';
part 'src/services/task.dart';
part 'src/services/voice_changer.dart';

part 'src/models/blob.dart';
part 'src/models/character.dart';
part 'src/models/pay.dart';
part 'src/models/price.dart';
part 'src/models/task.dart';
part 'src/models/token.dart';

part 'src/client.dart';
