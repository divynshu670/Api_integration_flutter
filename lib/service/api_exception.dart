class ApiException implements Exception {
  final String? backendMessage;
  final int? statusCode;

  ApiException(this.backendMessage, {this.statusCode});

  String get messege {
    switch (statusCode) {
      case 400:
        return 'Invalid request. Please try again.';
      case 401:
        return 'Session expired. Please login again.';
      case 403:
        return 'You don’t have permission to do this.';
      case 404:
        return 'Requested data not found.';
      case 409:
        return 'Data already exists.';
      case 500:
        return 'Server error. Please try later.';
      default:
        return backendMessage?.isNotEmpty == true
            ? backendMessage!
            : 'Something went wrong. Please try again.';
    }
  }
}
