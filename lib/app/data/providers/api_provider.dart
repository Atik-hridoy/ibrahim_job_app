import 'package:get/get.dart';

class ApiProvider extends GetConnect {
  @override
  void onInit() {
    httpClient.baseUrl = 'https://api.example.com';
    httpClient.timeout = const Duration(seconds: 30);
    
    // Add request interceptor
    httpClient.addRequestModifier<dynamic>((request) {
      request.headers['Accept'] = 'application/json';
      return request;
    });
    
    super.onInit();
  }

  Future<Response> getJobs() async {
    return await get('/jobs');
  }

  Future<Response> getJobById(String id) async {
    return await get('/jobs/$id');
  }

  Future<Response> applyForJob(String jobId, Map<String, dynamic> data) async {
    return await post('/jobs/$jobId/apply', data);
  }
}
