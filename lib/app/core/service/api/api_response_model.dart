class ApiResponseModel {
  final int? _statusCode;
  final Map? _data;

  ApiResponseModel(this._statusCode, this._data);

  bool get isSuccess => _statusCode == 200;

  int get statusCode => _statusCode ?? 500;

  String get message {
    if (_statusCode == 502) {
      return "Please, start the Server";
    }
    return _data?['message']?.toString() ?? "Some Thing Wrong";
  }

  Map get data => _data ?? {};
}
