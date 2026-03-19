part of '../../fxa.dart';

Future<Blob?> uploadHelper(
  Uint8List file,
  String filename,
  void Function(int sentBytes, int totalBytes) progress,
) async {
  const uri = 'https://fxaapp.ir/api/v1/blob/upload';
  final u = Uri.parse(uri);

  final request = http.MultipartRequest('POST', u);

  request.headers['Authorization'] = _authorization;

  final totalByteLength = file.length;
  final fileStream = http.ByteStream.fromBytes(file);

  // int byteCount = 0;
  // Stream<List<int>> streamUpload = fileStream.transform(
  //   StreamTransformer.fromHandlers(
  //     handleData: (data, sink) {
  //       byteCount += data.length;

  //       progress?.call(byteCount, totalByteLength);

  //       sink.add(data);
  //     },
  //     handleError: (error, stack, sink) {
  //       //
  //     },
  //     handleDone: (sink) {
  //       sink.close();
  //       // UPLOAD DONE;
  //     },
  //   ),
  // );

  final filePart = http.MultipartFile(
    'file',
    fileStream,
    totalByteLength,
    filename: filename,
  );

  request.files.add(filePart);

  final resp = await request.send();

  if (resp.statusCode != 200) {
    return null;
  }

  final codeUnits = await resp.stream.toBytes();

  final result = utf8.decode(codeUnits);
  final json = jsonDecode(result);
  final map = Map<String, dynamic>.from(json);

  final blob = Blob.fromJson(map);
  return blob;
}
