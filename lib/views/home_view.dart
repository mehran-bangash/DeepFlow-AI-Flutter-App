import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../viewmodels/focus_provider.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});
  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final ScrollController _scrollController = ScrollController();

  final List<Map<String, String>> feedData = List.generate(25, (index) => {
    "title": "Neural Exploration #${index + 101}",
    "tag": index % 2 == 0 ? "DEEP FLOW" : "COGNITIVE",
    "image": "https://picsum.photos/seed/${index + 77}/800/1200",
  });

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      ref.read(focusProvider.notifier).updateScroll(_scrollController.offset);
    });
  }

  @override
  Widget build(BuildContext context) {
    final focusState = ref.watch(focusProvider);

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Main Feed
          CustomScrollView(
            controller: _scrollController,
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(child: SizedBox(height: 12.h)),
              SliverList(
                delegate: SliverChildBuilderDelegate(
                      (context, index) => _buildProCard(feedData[index]),
                  childCount: feedData.length,
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 100)),
            ],
          ),

          // Glassmorphic Neural Header
          _buildNeuralHeader(focusState),
        ],
      ),
    );
  }

  Widget _buildNeuralHeader(FocusState state) {
    bool isFocused = state.status == "FOCUSED";
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: Container(
        height: 14.h,
        padding: EdgeInsets.fromLTRB(5.w, 6.h, 5.w, 0),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.black, Colors.black.withOpacity(0)],
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("DEEPFLOW AI",
                    style: GoogleFonts.firaCode(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18.sp,
                        letterSpacing: 2
                    )
                ),
                Text("PHYSICAL COGNITION ACTIVE",
                    style: GoogleFonts.firaCode(color: Colors.white38, fontSize: 11.sp)
                ),
              ],
            ),
            // Focus Status Capsule
            Container(
              padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 0.8.h),
              decoration: BoxDecoration(
                  color: isFocused ? Colors.cyan.withOpacity(0.1) : Colors.red.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: isFocused ? Colors.cyan : Colors.red, width: 1),
                  boxShadow: [
                    BoxShadow(
                      color: (isFocused ? Colors.cyan : Colors.red).withOpacity(0.2),
                      blurRadius: 10,
                    )
                  ]
              ),
              child: Row(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: isFocused ? Colors.cyan : Colors.red,
                      shape: BoxShape.circle,
                    ),
                  ),
                  SizedBox(width: 2.w),
                  Text(
                    state.status,
                    style: GoogleFonts.plusJakartaSans(
                        color: isFocused ? Colors.cyan : Colors.red,
                        fontWeight: FontWeight.bold,
                        fontSize: 13.sp
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProCard(Map<String, String> item) {
    return Container(
      height: 50.h,
      margin: EdgeInsets.symmetric(horizontal: 5.w, vertical: 2.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        image: DecorationImage(
          image: NetworkImage(item['image']!),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: [
          // Gradient Overlay
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Colors.black.withOpacity(0.8)],
              ),
            ),
          ),
          // Content
          Padding(
            padding: EdgeInsets.all(6.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(item['tag']!, style: TextStyle(color: Colors.white, fontSize: 10.sp)),
                ),
                SizedBox(height: 1.h),
                Text(
                  item['title']!,
                  style: GoogleFonts.plusJakartaSans(
                    color: Colors.white,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}