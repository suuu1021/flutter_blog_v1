import 'package:dio/dio.dart';
import 'package:flutter_blog/_core/utils/my_http.dart';
import 'package:logger/logger.dart';
import 'package:flutter/material.dart';

class UserRepository {
  // 회원 가입 요청 - post 요청
  Future<Map<String, dynamic>> join(
      String username, String password, String email) async {
    // 1. 요청 데이터 구성 - map 구조로 설계
    final requestBody = {
      "username": username,
      "password": password,
      "email": email,
    };
    // 2. HTTP post 요청
    Response response = await dio.post("/join", data: requestBody);
    // 3. 응답 처리
    final responseBody = response.data; // body 데이터 모두
    Logger().d(responseBody); // 개발용 로깅 처리
    // 4. 리턴
    return requestBody;
  }

// 로그인 요청
  Future<Map<String, dynamic>> login(String username, String password) async {
    final requestBody = {
      "username": username,
      "password": password,
    };
    Response response = await dio.post("/login", data: requestBody);
    final responseBody = response.data;
    Logger().d(responseBody);
    return requestBody;
  }

// 자동 로그인
  Future<Map<String, dynamic>> autoLogin(String accessToken) async {
    Response response = await dio.post(
      "/auto/login",
      options: Options(
        headers: {"Authorization": accessToken},
      ),
    );

    Map<String, dynamic> responseBody = response.data;
    Logger().e(responseBody);
    return responseBody;
  }
}

void main() {
  // UserRepository().join('qwer', '1234', 'qwer@naver.com');
  UserRepository().login('qwer', '1234');
  // UserRepository().autoLogin(
  //     "Bearer eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzUxMiJ9.eyJpbWdVcmwiOiIvaW1hZ2VzLzEucG5nIiwic3ViIjoibWV0YWNvZGluZyIsImlkIjo1LCJleHAiOjE3NTU3NTY3NTQsInVzZXJuYW1lIjoicXdlciJ9.gkrlR6hiQnwSVyHZ2-cqsFnCEbzurIz0OiPnl7sHPzAOA2z213CFescd0ciSb2FVlLDmXKaKU5Oph-OWobfPWA");
}
