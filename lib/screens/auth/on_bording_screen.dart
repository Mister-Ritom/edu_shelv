import 'package:edu_shelv/services/prefs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter_svg/svg.dart';

final _currentPageProvider = StateProvider<int>((ref) => 0);

class OnBordingScreen extends ConsumerWidget {
  OnBordingScreen({super.key});

  final List<Widget> _pages = const [
    OnBordingScreenChild(
      header: 'Now reading books will be easier than ever',
      description:
          'Discover new world, join a vibrant community of learners, and unlock your potential with our app.',
      svgAsset: 'assets/on_bording_svg/Frame-1.svg',
    ),
    OnBordingScreenChild(
      header: 'Track Your Progress',
      description:
          'Monitor your learning journey with ease. Our app provides insightful analytics to help you stay motivated and achieve your goals.',
      svgAsset: 'assets/on_bording_svg/Frame-2.svg',
    ),
    OnBordingScreenChild(
      header: 'Start Your Adventure',
      description:
          'Ready to embark on a quest for inspiration and knowledge? Your adventure begins now. Let\'s go!',
      svgAsset: 'assets/on_bording_svg/Frame-3.svg',
    ),
  ];

  final PageController _pageController = PageController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentPage = ref.watch(_currentPageProvider);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView(
                controller: _pageController,
                children: _pages,
                onPageChanged: (index) {
                  ref.read(_currentPageProvider.notifier).state = index;
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _pages.length,
                (index) => Container(
                  margin: EdgeInsets.symmetric(
                    horizontal: currentPage == index ? 4 : 2,
                    vertical: 16.0,
                  ),
                  width: currentPage == index ? 8 : 4,
                  height: 8,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: currentPage == index ? Colors.blue : Colors.grey,
                  ),
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                // Mark onboarding as completed
                Prefs.setOnBordingCompleted(true, ref);
              },
              child: Text('Get Started'),
            ),
          ],
        ),
      ),
    );
  }
}

class OnBordingScreenChild extends StatelessWidget {
  final String header;
  final String description;
  final String svgAsset;

  const OnBordingScreenChild({
    super.key,
    required this.header,
    required this.description,
    required this.svgAsset,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(svgAsset, height: 200),
          SizedBox(height: 32),
          Text(header, style: Theme.of(context).textTheme.headlineMedium),
          SizedBox(height: 16),
          Text(
            description,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
