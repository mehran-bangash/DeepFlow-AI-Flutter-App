import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF010101),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.segment_rounded, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(),
            SizedBox(height: 3.h),
            _buildStatsRow(),
            SizedBox(height: 4.h),
            _buildBio(),
            SizedBox(height: 4.h),
            _buildDigitalHealthCard(),
            SizedBox(height: 2.h),
            _buildActionButtons(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFF00D1FF), width: 2),
          ),
          child: CircleAvatar(
            radius: 50,
            backgroundColor: Colors.grey[900],
            backgroundImage: const NetworkImage(
              'https://images.pexels.com/photos/220453/pexels-photo-220453.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1',
            ),
          ),
        ),
        SizedBox(height: 2.h),
        Text(
          "Mehran Ali",
          style: GoogleFonts.plusJakartaSans(
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        Text(
          "@mehran_ai",
          style: GoogleFonts.firaCode(
            fontSize: 14.sp,
            color: const Color(0xFF00D1FF).withOpacity(0.7),
          ),
        ),
      ],
    );
  }

  Widget _buildStatsRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _statItem("Posts", "128"),
        _verticalDivider(),
        _statItem("Followers", "2.4k"),
        _verticalDivider(),
        _statItem("Focus Rank", "Top 5%"),
      ],
    );
  }

  Widget _statItem(String label, String value) {
    return Column(
      children: [
        Text(value, style: TextStyle(color: Colors.white, fontSize: 17.sp, fontWeight: FontWeight.bold)),
        Text(label, style: TextStyle(color: Colors.white38, fontSize: 13.sp)),
      ],
    );
  }

  Widget _verticalDivider() {
    return Container(height: 30, width: 1, color: Colors.white10);
  }

  Widget _buildBio() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8.w),
      child: Text(
        "AI Researcher & Digital Minimalist. Exploring the boundaries of behavioral intelligence and human focus.",
        textAlign: TextAlign.center,
        style: TextStyle(color: Colors.white70, fontSize: 14.sp, height: 1.5),
      ),
    );
  }

  Widget _buildDigitalHealthCard() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 5.w),
      padding: EdgeInsets.all(5.w),
      decoration: BoxDecoration(
        color: const Color(0xFF0A0A0A),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF00D1FF).withOpacity(0.1)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(Icons.auto_graph_rounded, color: Color(0xFF00D1FF), size: 20),
              SizedBox(width: 3.w),
              Text("DEEPFLOW SUMMARY",
                  style: GoogleFonts.firaCode(fontSize: 13.sp, color: Colors.white54)),
            ],
          ),
          SizedBox(height: 2.h),
          _healthRow("Avg. Focus Session", "42 mins"),
          const Divider(color: Colors.white10),
          _healthRow("Mindless Scroll Avoided", "12 hrs/mo"),
        ],
      ),
    );
  }

  Widget _healthRow(String title, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 1.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(color: Colors.white)),
          Text(value, style: const TextStyle(color: Color(0xFF00D1FF), fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Padding(
      padding: EdgeInsets.all(5.w),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00D1FF),
                foregroundColor: Colors.black,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                padding: EdgeInsets.symmetric(vertical: 1.5.h),
              ),
              child: const Text("Edit Profile", style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
          SizedBox(width: 3.w),
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFF1A1A1A),
              borderRadius: BorderRadius.circular(12),
            ),
            child: IconButton(
              icon: const Icon(Icons.share_outlined, color: Colors.white),
              onPressed: () {},
            ),
          )
        ],
      ),
    );
  }
}