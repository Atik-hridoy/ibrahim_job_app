import 'dart:async';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:mime/mime.dart';
import '../../../config/api/api_enpoint.dart';
import '../../utils/log/api_log.dart';
import '../storage/storage_service.dart';
import 'api_response_model.dart';

class ApiService {
  static final Dio _dio = _getMyDio();

  /// ========== [ HTTP METHODS ] ========== ///
  static Future<ApiResponseModel> post(
      String url, {
        dynamic body,
        Map<String, String>? header,
      }) => _request(url, "POST", body: body, header: header);

  static Future<ApiResponseModel> get(
      String url, {
        Map<String, String>? header,
      }) => _request(url, "GET", header: header);

  static Future<ApiResponseModel> put(
      String url, {
        dynamic body,
        Map<String, String>? header,
      }) => _request(url, "PUT", body: body, header: header);

  static Future<ApiResponseModel> patch(
      String url, {
        dynamic body,
        Map<String, String>? header,
      }) => _request(url, "PATCH", body: body, header: header);

  static Future<ApiResponseModel> delete(
      String url, {
        dynamic body,
        Map<String, String>? header,
      }) => _request(url, "DELETE", body: body, header: header);

  // static Future<ApiResponseModel> multipart(
  //     String url, {
  //       Map<String, String> header = const {},
  //       Map<String, String> body = const {},
  //       String method = "POST",
  //       String imageName = 'image',
  //       String? imagePath,
  //     }) async {
  //   FormData formData = FormData();
  //   if (imagePath != null && imagePath.isNotEmpty) {
  //     File file = File(imagePath);
  //     String extension = file.path.split('.').last.toLowerCase();
  //     String? mimeType = lookupMimeType(imagePath);
  //
  //     formData.files.add(
  //       MapEntry(
  //         imageName,
  //         await MultipartFile.fromFile(
  //           imagePath,
  //           filename: "$imageName.$extension",
  //           contentType:
  //           mimeType != null
  //               ? DioMediaType.parse(mimeType)
  //               : DioMediaType.parse("image/jpeg"),
  //         ),
  //       ),
  //     );
  //   }
  //
  //   body.forEach((key, value) {
  //     formData.fields.add(MapEntry(key, value));
  //   });
  //
  //   header['Content-Type'] = "multipart/form-data";
  //
  //   return _request(url, method, body: formData, header: header);
  // }


  static Future<ApiResponseModel> multipart(
      String url, {
        Map<String, String>? header, // const {} সরিয়ে nullable করা হলো
        Map<String, String>? body,   // const {} সরিয়ে nullable করা হলো
        String method = "POST",
        String imageName = 'image',
        String? imagePath,
      }) async {

    // এখানে নতুন 'Modifiable' ম্যাপ তৈরি করা হচ্ছে
    final Map<String, String> finalHeader = header ?? {};
    final Map<String, String> finalBody = body ?? {};

    FormData formData = FormData();
    if (imagePath != null && imagePath.isNotEmpty) {
      File file = File(imagePath);
      String extension = file.path.split('.').last.toLowerCase();
      String? mimeType = lookupMimeType(imagePath);

      formData.files.add(
        MapEntry(
          imageName,
          await MultipartFile.fromFile(
            imagePath,
            filename: "$imageName.$extension",
            contentType: mimeType != null
                ? DioMediaType.parse(mimeType)
                : DioMediaType.parse("image/jpeg"),
          ),
        ),
      );
    }

    // এখন finalBody ব্যবহার করলে আর এরর আসবে না
    finalBody.forEach((key, value) {
      formData.fields.add(MapEntry(key, value));
    });

    // finalHeader এখন পরিবর্তনযোগ্য (Modifiable)
    finalHeader['Content-Type'] = "multipart/form-data";

    return _request(url, method, body: formData, header: finalHeader);
  }

  static Future<ApiResponseModel> postFormData(
      String url,
      FormData formData, {
        Map<String, String>? header,
      }) async {
    final headers = header ?? {};
    headers['Content-Type'] = "multipart/form-data";
    return _request(url, "POST", body: formData, header: headers);
  }

  /// ========== [ API REQUEST HANDLER ] ========== ///
  static Future<ApiResponseModel> _request(
      String url,
      String method, {
        dynamic body,
        Map<String, String>? header,
      }) async {
    try {
      final response = await _dio.request(
        url,
        data: body,
        options: Options(method: method, headers: header),
      );
      return _handleResponse(response);
    } catch (e) {
      return _handleError(e);
    }
  }

  static ApiResponseModel _handleResponse(Response response) {
    if (response.statusCode == 201) {
      return ApiResponseModel(200, response.data);
    }
    return ApiResponseModel(response.statusCode, response.data);
  }

  static ApiResponseModel _handleError(dynamic error) {
    try {
      return _handleDioException(error);
    } catch (e) {
      return ApiResponseModel(500, {});
    }
  }

  static ApiResponseModel _handleDioException(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
        return ApiResponseModel(408, {"message": "Request Time Out"});

      case DioExceptionType.badResponse:
        return ApiResponseModel(
          error.response?.statusCode,
          error.response?.data,
        );

      case DioExceptionType.connectionError:
        return ApiResponseModel(503, {
          "message": "No internet connection",
        });

      default:
        return ApiResponseModel(400, {});
    }
  }
}

/// ========== [ DIO INSTANCE WITH INTERCEPTORS ] ========== ///
Dio _getMyDio() {
  Dio dio = Dio();

  dio.interceptors.add(apiLog());

  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) {
        options
          ..headers["Authorization"] ??= "Bearer ${LocalStorage.token}"
          ..headers["Content-Type"] ??= "application/json"
          ..connectTimeout = const Duration(seconds: 30)
          ..sendTimeout = const Duration(seconds: 30)
          ..receiveDataWhenStatusError = true
          ..responseType = ResponseType.json
          ..receiveTimeout = const Duration(seconds: 30)
          ..baseUrl =
          options.baseUrl.startsWith("http") ? "" : ApiEndPoint.localServer;
        handler.next(options);
      },
      onResponse: (response, handler) {
        handler.next(response);
      },
      onError: (error, handler) {
        handler.next(error);
      },
    ),
  );

  return dio;
}
