import 'package:flutter/material.dart';

import 'package:calendar_scheduler/consts/colors.dart';
import 'package:calendar_scheduler/widgets/login_text_field.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  // Form을 제어할 때 사용되는 GlobalKey
  // 제어하고 싶은 Form의 key 매개변수에 입력
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  String email = '';   // Form을 저장했을 때 이메일을 저장할 프로퍼티
  String password = '';   // Form을 저장했을 때 비밀번호를 저장할 프로퍼티

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,   // 순백색 배경 명시
      // 깔끔한 디자인을 위한 좌, 우 패딩
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Form(
          key: formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,   // 세로로 중앙 배치
            crossAxisAlignment: CrossAxisAlignment.stretch,   // 가로는 최대한의 크기로 확장
            children: [
              // 로고를 화면 너비의 절반만큼의 크기로 렌더링하고 가운데 정렬
              Align(
                alignment: Alignment.center,
                child: Image.asset(
                  'assets/img/logo.png',
                  width: MediaQuery.of(context).size.width * 0.38,
                ),
              ),
              const SizedBox(height: 64.0),
              // 로그인 텍스트 필드
              LoginTextField(
                onSaved: (String? value) {
                  email = value!.trim();   // 앞뒤 공백 제거 후 저장
                },
                // Form의 validator 함수를 실행하면 입력 값을 확인
                validator: (String? value) {
                  // 이메일이 입력되지 않았다면 에러 메시지를 반환
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your e-mail!';
                  }
                  // 정규표현식을 이용해 앞뒤 공백을 제거(trim)한 상태로 이메일 형식 확인
                  if (!RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',).hasMatch(value.trim())) {
                    return 'Please enter a valid e-mail format!';
                  }
                  return null;   // 입력 값에 문제가 없다면 null 반환
                },
                hintText: 'E-mail',
              ),
              const SizedBox(height: 8.0),
              // 비밀번호 텍스트 필드
              LoginTextField(
                onSaved: (String? value) {
                  password = value!;   // 입력한 문자열 원본 그대로 저장
                },
                validator: (String? value) {
                  // 비밀번호이 입력되지 않았다면 에러 메시지를 반환
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your password!';
                  }
                  // 입력된 비밀번호가 4~8자리 사이인지 확인
                  if (value.length < 4 || value.length > 8) {
                    return 'Please enter a password 4~8 characters!';
                  }
                  return null;   // 입력 값에 문제가 없다면 null 반환
                },
                obscureText: true,   // 텍스트 필드에 입력된 값이 true일 경우 보이지 않도록 설정
                hintText: 'Password',
              ),
              const SizedBox(height: 16.0),
              // 로그인 버튼
              ElevatedButton(
                onPressed: () async {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: SECONDARY_COLOR,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 14.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
                child: const Text(
                  'Sign in',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              // 회원가입 버튼
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: LIGHT_GREY_COLOR,
                  foregroundColor: SECONDARY_COLOR,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 14.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
                child: const Text(
                  'Sign up',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}