/// Failure base class and specific failure types.
abstract class Failure {
  final String message;
  final String? messageUr;

  const Failure({required this.message, this.messageUr});

  @override
  String toString() => 'Failure: $message';
}

class ServerFailure extends Failure {
  const ServerFailure({
    super.message = 'A server error occurred. Please try again.',
    super.messageUr = 'سرور میں خرابی۔ براہ کرم دوبارہ کوشش کریں۔',
  });
}

class NetworkFailure extends Failure {
  const NetworkFailure({
    super.message = 'No internet connection. Please check your network.',
    super.messageUr = 'انٹرنیٹ کنکشن نہیں۔ براہ کرم اپنا نیٹ ورک چیک کریں۔',
  });
}

class CacheFailure extends Failure {
  const CacheFailure({
    super.message = 'Unable to retrieve cached data.',
    super.messageUr = 'کیش ڈیٹا حاصل کرنے میں ناکامی۔',
  });
}

class ValidationFailure extends Failure {
  const ValidationFailure({
    required super.message,
    super.messageUr,
  });
}
