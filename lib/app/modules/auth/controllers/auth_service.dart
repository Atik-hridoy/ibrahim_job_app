import 'package:get/get.dart';

class AuthService extends GetxService {
  // টোকেনটি রাখার জন্য ভেরিয়েবল
  String? accessToken;

  // টোকেন সেট করার মেথড
  void setToken(String token) {
    accessToken = token;
    print("Token Saved Globally: $accessToken");
  }

  // টোকেন পাওয়ার মেথড
  String? getToken() => accessToken;
}