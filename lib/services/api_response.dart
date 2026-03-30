abstract class ApiResponse {}

class ApiSuccessResponse extends ApiResponse {
  final int statusCode;
  final Map<String, dynamic> data;
  ApiSuccessResponse({
    required this.data,
    required this.statusCode,
  });
}

class ApiErrorResponse extends ApiResponse {
  final int statusCode;
  final Map<String, dynamic> data;
  ApiErrorResponse({
    required this.data,
    required this.statusCode,
  });
}

class ApiFailureResponse extends ApiResponse {
  final int statusCode;
  final String data;
  ApiFailureResponse({
    required this.data,
    required this.statusCode,
  });
}
