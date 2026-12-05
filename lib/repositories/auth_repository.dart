import 'dart:io';

import 'package:dio/dio.dart';

class AuthRepository {
  final _dio = Dio();
  //* Emulator *//
  // Android에서는 10.0.2.2가 localhost에 해당
  // final _targetUrl = 'http://${Platform.isAndroid ? '10.0.2.2' : 'localhost'}:3000/auth';
  //* Android 실제 기기 + ADB Reverse *//
  // 백엔드 서버가 켜진 새 터미널에서 'adb reverse tcp:3000 tcp:3000' 입력하고 성공하면 '3000' 출력
  final _targetUrl = 'http://localhost:3000/auth';
  //* iOS 실제 기기 *//
  // 터미널에서 'ipconfig getifaddr en0' 입력하고 IP 확인
  // final _targetUrl = 'http://[Mac IP Address]:3000/auth';

  Future<({String refreshToken, String accessToken})> register({
    required String email,
    required String password,
  }) async {
    final result = await _dio.post(
      '$_targetUrl/register/email',
      data: {
        'email': email,
        'password': password,
      },
    );

    return(refreshToken: result.data['refreshToken'] as String, 
        accessToken: result.data['accessToken'] as String);
  }
}