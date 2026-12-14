class AppErrors {
  static const String networkError = 'networkError';
  static const String timeoutError = 'timeoutError';
  static const String serverError = 'serverError';
  static const String unexpectedError = 'unexpectedError';

  static const String badRequest = 'badRequest';
  static const String unauthorized = 'unauthorized';
  static const String forbidden = 'forbidden';
  static const String notFound = 'notFound';
  static const String conflict = 'conflict';
  static const String validationError = 'validationError';
  static const String tooManyRequests = 'tooManyRequests';
  static const String serviceUnavailable = 'serviceUnavailable';

  static const String cacheError = 'cacheError';
  static const String requestCancelled = 'requestCancelled';

  // Speech Recognition Errors
  static const String speechUnavailable = 'speechUnavailable';
  static const String speechRecognitionError = 'speechRecognitionError';

  // Audio Recording Errors
  static const String microphonePermissionDenied = 'microphonePermissionDenied';
  static const String audioRecordingError = 'audioRecordingError';
  static const String emptyRecording = 'emptyRecording';
}
