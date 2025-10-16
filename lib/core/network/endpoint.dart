enum HttpMethod { get, post, put, patch, delete }

abstract class Endpoint {
  String get route;
  HttpMethod get httpMethod;
  Map<String, dynamic>? get body => null;
  Map<String, dynamic>? get queryParameters => null;
  Map<String, String>? get headers => null;
}



