import 'package:flutter/material.dart';
import 'package:hotstar_card_slider/stacked_crousel.dart';

void main() => runApp(const DemoApp());

class DemoApp extends StatelessWidget {
  const DemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0D0D0D),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          children: [
            const SizedBox(height: 16),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'For You',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Icon(Icons.cast, color: Colors.white54, size: 22),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // ── The Carousel ──────────────────────────────────────────────
            StackedCardCarousel(
              cardHeight: 340,
              horizontalPadding: 6,
              behindScale1: 0.96,
              behindScale2: 0.92,
              behindOpacity1: 0.75,
              behindOpacity2: 0.40,
              behindPeekY1: 10, // reduced — less vertical peek
              behindPeekY2: 18, // reduced — less vertical peek
              borderRadius: 18,
              peekWidth: 34,
              items: _carouselItems(),
              onPageChanged: (i) => debugPrint('Page: $i'),
            ),
            const SizedBox(height: 28),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 14),
              child: Text(
                'How Much Is Too Much Drama?',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 120,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                scrollDirection: Axis.horizontal,
                itemCount: 6,
                separatorBuilder: (_, _) => const SizedBox(width: 10),
                itemBuilder: (_, i) => _ThumbCard(index: i),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _carouselItems() => [
    _FeaturedCard(
      tag: 'HIGHLIGHTS',
      tagColor: const Color(0xFFE91E8C),
      title: 'Flawless AUS Deny\nIndia SF Spot',
      meta: "ICC Women's T20 World Cup 2026  ·  14m  ·  Cricket",
      accent: 'Australia won by 6 wickets',
      gradientColors: [const Color(0xFF1A3A6C), const Color(0xFF0D1020)],
    ),
    _FeaturedCard(
      tag: 'LIVE',
      tagColor: const Color(0xFFEF4444),
      title: 'India vs Pakistan\nSuper Over Thriller',
      meta: 'Asia Cup 2026  ·  Live  ·  Cricket',
      accent: '🔴  Streaming now',
      gradientColors: [const Color(0xFF2d1a1a), const Color(0xFF0d0d1a)],
    ),
    _FeaturedCard(
      tag: 'SERIES',
      tagColor: const Color(0xFF8B5CF6),
      title: 'The Family Man\nSeason 4',
      meta: 'Action  ·  Thriller  ·  8 Episodes',
      accent: 'New episodes every Friday',
      gradientColors: [const Color(0xFF1a1040), const Color(0xFF0d0820)],
    ),
    _FeaturedCard(
      tag: 'MOVIE',
      tagColor: const Color(0xFFF59E0B),
      title: 'Pushpa 3:\nThe Rule',
      meta: 'Action  ·  Hindi  ·  2h 48m',
      accent: '★ 9.1   Trending #1',
      gradientColors: [const Color(0xFF2a1a00), const Color(0xFF0d0800)],
    ),
  ];
}

// ── Featured card content ─────────────────────────────────────────────────────
class _FeaturedCard extends StatelessWidget {
  const _FeaturedCard({
    required this.tag,
    required this.tagColor,
    required this.title,
    required this.meta,
    required this.accent,
    required this.gradientColors,
  });

  final String tag;
  final Color tagColor;
  final String title;
  final String meta;
  final String accent;
  final List<Color> gradientColors;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: gradientColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          // Subtle noise texture overlay
          Positioned.fill(child: CustomPaint(painter: _GridPainter())),
          // Bottom gradient for readability
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            height: 200,
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Color(0xDD000000)],
                ),
              ),
            ),
          ),
          // Content
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: tagColor,
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Text(
                      tag,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      height: 1.15,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    meta,
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    accent,
                    style: const TextStyle(
                      color: Color(0xFFFBBF24),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Play button
          Positioned(
            bottom: 16,
            right: 16,
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.4),
                  width: 1,
                ),
              ),
              child: const Icon(
                Icons.play_arrow_rounded,
                color: Colors.white,
                size: 26,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Subtle grid texture ───────────────────────────────────────────────────────
class _GridPainter extends CustomPainter {
  const _GridPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
          .withValues(alpha: 0.04) // alpha baked in
      ..strokeWidth = 0.5;
    const step = 30.0;
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(_) => false;
}

// ── Thumbnail card (second row) ───────────────────────────────────────────────
class _ThumbCard extends StatelessWidget {
  const _ThumbCard({required this.index});
  final int index;

  static const _colors = [
    Color(0xFF1a1040),
    Color(0xFF1A3A6C),
    Color(0xFF2d1a1a),
    Color(0xFF1a3c2a),
    Color(0xFF2a1a00),
    Color(0xFF1F1A4C),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 90,
      decoration: BoxDecoration(
        color: _colors[index % _colors.length],
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white10, width: 0.5),
      ),
    );
  }
}
