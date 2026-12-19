import 'dart:convert';
import 'dart:typed_data';

Uint8List? companyLogoBytes(Object? value) {
  if (value is! String || value.length > 1400000) return null;
  final match = RegExp(r'^data:image/[a-zA-Z0-9.+-]+;base64,')
      .firstMatch(value);
  if (match == null) return null;
  try {
    final bytes = base64Decode(value.substring(match.end));
    return bytes.isEmpty || bytes.length > 1024 * 1024 ? null : bytes;
  } on FormatException {
    return null;
  }
}
