// Compatibility: auth implementation lives in auth_rest_api.dart. Use that in new code.
import 'auth_rest_api.dart';

export 'auth_rest_api.dart' show AuthRestApi;

/// Alias for [AuthRestApi]. Prefer [AuthRestApi] for new code.
typedef AuthRestAdapter = AuthRestApi;
