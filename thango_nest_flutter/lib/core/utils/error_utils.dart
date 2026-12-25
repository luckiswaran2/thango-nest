import 'package:thango_nest_client/thango_nest_client.dart';

/// Converts Serverpod/network errors into concise user-friendly messages.
String formatErrorMessage(Object error) {
  if (error is ThangoException) {
    return error.message;
  }
  final raw = error.toString();
  if (raw.contains('Connection refused') ||
      raw.contains('Failed host lookup') ||
      raw.contains('SocketException') ||
      raw.contains('ClientException')) {
    return 'Cannot reach the server. Check that Serverpod is running and try again.';
  }
  return raw.replaceFirst('Exception: ', '');
}
