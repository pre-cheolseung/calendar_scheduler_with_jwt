import 'package:flutter/material.dart';

import 'package:calendar_scheduler/consts/colors.dart';
import 'package:calendar_scheduler/widgets/login_text_field.dart';

class AuthScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 깔끔한 디자인을 위한 좌, 우 패딩
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,   // 세로로 중앙 배치
          crossAxisAlignment: CrossAxisAlignment.stretch,   // 가로는 최대한의 크기로 확장
          children: [
            // 로고를 화면 너비의 절반만큼의 크기로 렌더링하고 가운데 정렬
            Align(
              alignment: Alignment.center,
              child: Image.asset(
                'assets/img/logo.png',
                width: MediaQuery.of(context).size.width * 0.5,
              ),
            ),
            const SizedBox(height: 64.0),
            // 로그인 텍스트 필드
            LoginTextField(
              onSaved: (String? val) {},
              validator: (String? val) {
                return null;
              },
              hintText: 'E-mail',
            ),
            const SizedBox(height: 8.0),
            // 비밀번호 텍스트 필드
            LoginTextField(
              onSaved: (String? val) {},
              validator: (String? val) {
                return null;
              },
              obscureText: true,
              hintText: 'Password',
            ),
            const SizedBox(height: 16.0),
            // 회원가입 버튼
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: SECONDARY_COLOR,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(5.0),
                ),
              ),
              child: Text('Sign up'),
            ),
            // 로그인 버튼
            ElevatedButton(
              onPressed: () async {},
              style: ElevatedButton.styleFrom(
                backgroundColor: SECONDARY_COLOR,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(5.0),
                ),
              ),
              child: Text('Sign in')
            ),
          ],
        ),
      ),
    );
  }
}