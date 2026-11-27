import 'package:flutter/material.dart';
import 'dart:async';
import '../theme/jss_theme.dart';

class JSSRecruiterMarquee extends StatefulWidget {
  final List<String> recruiters;
  const JSSRecruiterMarquee({super.key, required this.recruiters});

  @override
  State<JSSRecruiterMarquee> createState() => _JSSRecruiterMarqueeState();
}

class _JSSRecruiterMarqueeState extends State<JSSRecruiterMarquee> {
  late final ScrollController _scrollController;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    
    // Auto-scroll ticker / roller
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startScrolling();
    });
  }

  void _startScrolling() {
    _timer = Timer.periodic(const Duration(milliseconds: 35), (timer) {
      if (_scrollController.hasClients) {
        double maxScroll = _scrollController.position.maxScrollExtent;
        double currentScroll = _scrollController.offset;
        
        if (currentScroll >= maxScroll) {
          _scrollController.jumpTo(0);
        } else {
          _scrollController.jumpTo(currentScroll + 1.0);
        }
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Duplicate list to create a seamless infinite loop effect
    final extendedRecruiters = [...widget.recruiters, ...widget.recruiters, ...widget.recruiters];

    return SizedBox(
      height: 70,
      child: ListView.builder(
        controller: _scrollController,
        scrollDirection: Axis.horizontal,
        physics: const NeverScrollableScrollPhysics(), // Controlled programmatically as a roller
        itemCount: extendedRecruiters.length,
        itemBuilder: (context, index) {
          final name = extendedRecruiters[index];
          final assetPath = 'assets/images/${name.toLowerCase()}.png';
          return Container(
            width: 120,
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.95),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: JSSColors.goldenAccent.withValues(alpha: 0.5)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Center(
              child: Image.asset(
                assetPath,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => Text(
                  name,
                  style: const TextStyle(
                    fontWeight: FontWeight.w900,
                    color: JSSColors.primaryMaroon,
                    fontSize: 15,
                    letterSpacing: 0.8,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
