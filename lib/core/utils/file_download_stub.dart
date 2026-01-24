import 'dart:typed_data';

void downloadFile(Uint8List bytes, String fileName) {
  // No-op for non-web platforms (or implement valid fallback if needed)
  // On mobile, we handle saving differently in the main code.
  // This helper is specifically for the "Web Download" action.
}
