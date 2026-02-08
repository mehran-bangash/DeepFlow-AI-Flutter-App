import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../viewmodels/focus_provider.dart';

class InsightsView extends ConsumerWidget {
  const InsightsView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final focusState = ref.watch(focusProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF010101),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "NEURAL INSIGHTS",
          style: GoogleFonts.firaCode(
              fontSize: 17.sp,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 2
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(5.w),
          child: Column(
            children: [
              _buildChart(focusState.rhythmData),
              SizedBox(height: 4.h),
              _buildStatusCard(focusState.status),
              SizedBox(height: 4.h),
              _buildMetricGrid(focusState.score),
              SizedBox(height: 4.h),
              Text(
                  "ALGORITHMIC VERDICT BASED ON LAST 5 NODES",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.firaCode(color: Colors.white24, fontSize: 11.sp)
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildChart(List<double> data) {
    return Container(
      height: 25.h,
      width: double.infinity,
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: const Color(0xFF0A0A0A),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: CustomPaint(painter: RhythmPainter(data)),
    );
  }

  Widget _buildStatusCard(String status) {
    bool isFocused = status == "FOCUSED";
    return Container(
      padding: EdgeInsets.all(6.w),
      width: double.infinity,
      decoration: BoxDecoration(
        color: isFocused ? const Color(0xFF001F25) : const Color(0xFF1A0505),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
            color: isFocused
                ? const Color(0xFF00D1FF).withOpacity(0.3)
                : Colors.red.withOpacity(0.3)
        ),
      ),
      child: Column(
        children: [
          Icon(
            isFocused ? Icons.radar_rounded : Icons.warning_amber_rounded,
            color: isFocused ? const Color(0xFF00D1FF) : Colors.red,
            size: 32,
          ),
          SizedBox(height: 2.h),
          Text(
              isFocused ? "STABLE ENGAGEMENT" : "DETACHED BEHAVIOR",
              style: GoogleFonts.plusJakartaSans(
                  color: isFocused ? const Color(0xFF00D1FF) : Colors.red,
                  fontWeight: FontWeight.bold,
                  fontSize: 17.sp
              )
          ),
          SizedBox(height: 1.h),
          Text(
              isFocused
                  ? "Neural patterns indicate high cognitive synchronization with content."
                  : "Erratic thumb physics detected. High probability of mindless scrolling.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white54, fontSize: 14.sp)
          ),
        ],
      ),
    );
  }

  Widget _buildMetricGrid(double score) {
    return Row(
      children: [
        Expanded(child: _metricTile("CONFIDENCE", "${(score * 100).toInt()}%", Icons.verified_user_rounded)),
        SizedBox(width: 4.w),
        Expanded(child: _metricTile("MODE", score > 0.5 ? "FOCUSED" : "DISTRACTED", Icons.psychology_rounded)),
      ],
    );
  }

  Widget _metricTile(String label, String val, IconData icon) {
    return Container(
      padding: EdgeInsets.all(5.w),
      decoration: BoxDecoration(
          color: const Color(0xFF0A0A0A),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white12)
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.white24, size: 20),
          SizedBox(height: 2.h),
          Text(label, style: GoogleFonts.firaCode(fontSize: 10.sp, color: Colors.white38)),
          Text(val, style: GoogleFonts.plusJakartaSans(fontSize: 16.sp, fontWeight: FontWeight.bold, color: Colors.white)),
        ],
      ),
    );
  }
}

class RhythmPainter extends CustomPainter {
  final List<double> data;
  RhythmPainter(this.data);

  @override
  void paint(Canvas canvas, Size size) {
    if (data.isEmpty) return;
    final paint = Paint()
      ..color = const Color(0xFF00D1FF)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    final path = Path();
    double dx = size.width / (data.length - 1);
    for (int i = 0; i < data.length; i++) {
      double x = i * dx;
      double y = size.height - (data[i].clamp(0.0, 1.0) * size.height);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    canvas.drawPath(path, paint);
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}