import 'dart:math';
import 'package:flutter/material.dart';

class SleepPatternScreen extends StatefulWidget {
  const SleepPatternScreen({super.key});

  @override
  State<SleepPatternScreen> createState() => _SleepPatternScreenState();
}

class _SleepPatternScreenState extends State<SleepPatternScreen> {
  double startAngle = pi * 1.3; // 기본 취침 위치
  double endAngle = pi * 0.4;   // 기본 기상 위치

  Offset center = Offset.zero;
  double radius = 0;

  bool draggingStart = false;
  bool draggingEnd = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: Column(
        children: [
          const SizedBox(height: 10),

          // 제목
          const Text(
            "평소 수면 패턴은 어떤가요?",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 20),

          // 시간 표시
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _timeBox(angleToHour(startAngle)),
              const SizedBox(width: 8),
              const Text("~", style: TextStyle(fontSize: 22)),
              const SizedBox(width: 8),
              _timeBox(angleToHour(endAngle)),
            ],
          ),

          const SizedBox(height: 30),

          // 시계 전체
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                double size = constraints.biggest.width * 0.8;
                radius = size / 2;
                center = Offset(size / 2, size / 2);

                return Center(
                  child: GestureDetector(
                    onPanStart: (details) {
                      final touchPos = details.localPosition;

                      if (_isHandleTouched(touchPos, startAngle)) {
                        draggingStart = true;
                      } else if (_isHandleTouched(touchPos, endAngle)) {
                        draggingEnd = true;
                      }
                    },
                    onPanUpdate: (details) {
                      final touchPos = details.localPosition;
                      final angle = _positionToAngle(touchPos);

                      setState(() {
                        if (draggingStart) startAngle = angle;
                        if (draggingEnd) endAngle = angle;
                      });
                    },
                    onPanEnd: (_) {
                      draggingStart = false;
                      draggingEnd = false;
                    },
                    child: SizedBox(
                      width: size,
                      height: size,
                      child: CustomPaint(
                        painter: _ClockPainter(
                          startAngle: startAngle,
                          endAngle: endAngle,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 30),

          // 버튼
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.lightBlue.shade100,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(40),
                  ),
                ),
                onPressed: () {},
                child: const Text(
                  "다음",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 30),
        ],
      ),
    );
  }

  // 시간 표시 박스
  Widget _timeBox(int hour) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.black26),
      ),
      child: Text(
        "${hour.toString().padLeft(2, '0')}시",
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
      ),
    );
  }

  // 각도 → 0~23 시간
  int angleToHour(double angle) {
    double normalized = (angle + pi * 0.5) % (2 * pi);
    double hour = (normalized / (2 * pi)) * 24;
    return hour.round() % 24;
  }

  // 터치 위치 → 각도
  double _positionToAngle(Offset pos) {
    final dx = pos.dx - center.dx;
    final dy = pos.dy - center.dy;
    return atan2(dy, dx);
  }

  // 핸들 터치 체크
  bool _isHandleTouched(Offset pos, double angle) {
    final handlePos = Offset(
      center.dx + radius * cos(angle),
      center.dy + radius * sin(angle),
    );

    return (pos - handlePos).distance < 25;
  }
}

// ------------------------------ Painter ---------------------------------

class _ClockPainter extends CustomPainter {
  final double startAngle;
  final double endAngle;

  _ClockPainter({
    required this.startAngle,
    required this.endAngle,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width/2, size.height/2);
    final radius = size.width/2;

    final paintCircle = Paint()
      ..color = Colors.grey.shade200
      ..style = PaintingStyle.stroke
      ..strokeWidth = 16;

    final paintSleep = Paint()
      ..color = Colors.lightBlueAccent.withOpacity(0.4)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 16;

    final paintHandle = Paint()
      ..color = Colors.blueAccent
      ..style = PaintingStyle.fill;

    // 시계 테두리
    canvas.drawCircle(center, radius, paintCircle);

    // 수면 구간 (파란 영역)
    double sweep = (endAngle - startAngle);
    if (sweep < 0) sweep += 2*pi;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweep,
      false,
      paintSleep,
    );

    // 핸들 두 개
    Offset startPos = Offset(
      center.dx + radius * cos(startAngle),
      center.dy + radius * sin(startAngle),
    );

    Offset endPos = Offset(
      center.dx + radius * cos(endAngle),
      center.dy + radius * sin(endAngle),
    );

    canvas.drawCircle(startPos, 10, paintHandle);
    canvas.drawCircle(endPos, 10, paintHandle);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
