abstract class KError implements Exception {
  final String message;
  KError(this.message);

  @override
  String toString() => message;
}

class NoInternet extends KError {
  NoInternet({String? message})
    : super(message ?? 'The application requires access to the network');
}

class ParseError extends KError {
  ParseError({String? message}) : super(message ?? 'Parse error');
}

class ServerError extends KError {
  final dynamic err;
  ServerError({String? message, this.err})
    : super(message ?? 'Server error occurred');
}
