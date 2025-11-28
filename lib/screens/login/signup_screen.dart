import 'package:flutter/material.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  // 성별 선택 변수
  String gender = "남";

  // 약관 체크 상태
  bool agreeAll = false;
  bool agree1 = false;
  bool agree2 = false;
  bool agree3 = false;
  bool agree4 = false;

  // 날짜 선택 값
  String? selectedYear;
  String? selectedMonth;
  String? selectedDay;

  // 연/월/일 리스트 생성
  List<String> years =
      List.generate(70, (index) => "${2025 - index}"); // 1955 ~ 2025
  List<String> months =
      List.generate(12, (index) => "${index + 1}".padLeft(2, '0'));
  List<String> days =
      List.generate(31, (index) => "${index + 1}".padLeft(2, '0'));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 뒤로가기
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back_ios_new, size: 20),
            ),

            const SizedBox(height: 8),
            const Center(
              child: Text(
                "회원가입",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
              ),
            ),

            const SizedBox(height: 40),
            const Text("기본 정보",
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
            const SizedBox(height: 16),

            _inputBox("ID"),
            const SizedBox(height: 12),
            _inputBox("비밀번호", obscure: true),
            const SizedBox(height: 12),
            _inputBox("비밀번호 확인", obscure: true),

            const SizedBox(height: 20),
            const Text("닉네임",
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            _inputBox("닉네임"),

            const SizedBox(height: 30),

            // 생년월일
            const Text("생년월일",
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _dropdownBox("년", selectedYear, years,
                    (value) => setState(() => selectedYear = value)),
                _dropdownBox("월", selectedMonth, months,
                    (value) => setState(() => selectedMonth = value)),
                _dropdownBox("일", selectedDay, days,
                    (value) => setState(() => selectedDay = value)),
              ],
            ),

            const SizedBox(height: 30),

            // 성별 선택
            const Text("성별",
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            Row(
              children: [
                _genderButton("남"),
                const SizedBox(width: 8),
                _genderButton("여"),
              ],
            ),

            const SizedBox(height: 35),
            const Text("약관 동의",
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),

            // 전체 동의
            CheckboxListTile(
              title: const Text("전체 동의"),
              value: agreeAll,
              activeColor: Colors.black,
              onChanged: (value) {
                setState(() {
                  agreeAll = value!;
                  agree1 = value;
                  agree2 = value;
                  agree3 = value;
                  agree4 = value;
                });
              },
            ),

            _checkItem("이용약관 동의", agree1, (v) => setState(() => agree1 = v!)),
            _checkItem("개인정보 수집 및 이용 동의", agree2,
                (v) => setState(() => agree2 = v!)),
            _checkItem("민감 정보 처리 안내 동의", agree3,
                (v) => setState(() => agree3 = v!)),
            _checkItem("마케팅 정보 수신 동의 (선택)", agree4,
                (v) => setState(() => agree4 = v!)),

            const SizedBox(height: 40),

            // 회원가입 버튼
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  // 나중에 백엔드 연결 가능
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text("회원가입",
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 공통 input 박스
  Widget _inputBox(String hint, {bool obscure = false}) {
    return TextField(
      obscureText: obscure,
      decoration: InputDecoration(
        hintText: hint,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
    );
  }

  // 공통 드롭다운
  Widget _dropdownBox(
      String hint, String? value, List<String> list, Function(String?) onChange) {
    return Container(
      width: 95,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
          border: Border.all(color: Colors.black26),
          borderRadius: BorderRadius.circular(10)),
      child: DropdownButton<String>(
        hint: Text(hint),
        value: value,
        underline: const SizedBox(),
        isExpanded: true,
        onChanged: onChange,
        items: list
            .map((e) => DropdownMenuItem(
                  value: e,
                  child: Text(e),
                ))
            .toList(),
      ),
    );
  }

  // 성별 버튼
  Widget _genderButton(String text) {
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => gender = text),
        child: Container(
          height: 45,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: gender == text ? Colors.black : Colors.white,
            border: Border.all(color: Colors.black26),
          ),
          child: Center(
              child: Text(
            text,
            style: TextStyle(
                color: gender == text ? Colors.white : Colors.black,
                fontWeight: FontWeight.w500),
          )),
        ),
      ),
    );
  }

  // 체크박스 한 줄
  Widget _checkItem(String text, bool value, Function(bool?) onChange) {
    return CheckboxListTile(
      title: Text(text),
      value: value,
      activeColor: Colors.black,
      onChanged: onChange,
    );
  }
}
