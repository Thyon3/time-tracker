import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Onboarding screen for new users
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  bool _getStarted = false;

  final List<OnboardingPage> _pages = [
    OnboardingPage(
      title: 'Welcome to Time Tracker',
      description: 'Track your time, boost productivity, and achieve your goals with our powerful time management app.',
      image: 'assets/images/onboarding_welcome.png',
      icon: Icons.timer,
      color: Colors.blue,
    ),
    OnboardingPage(
      title: 'Track Your Time',
      description: 'Easily track time spent on different jobs and activities with our intuitive timer.',
      image: 'assets/images/onboarding_timer.png',
      icon: Icons.play_circle,
      color: Colors.green,
    ),
    OnboardingPage(
      title: 'Detailed Reports',
      description: 'Get comprehensive insights and reports about your time usage and productivity patterns.',
      image: 'assets/images/onboarding_reports.png',
      icon: Icons.analytics,
      color: Colors.orange,
    ),
    OnboardingPage(
      title: 'Set Goals',
      description: 'Define and track your goals to stay motivated and achieve more every day.',
      image: 'assets/images/onboarding_goals.png',
      icon: Icons.flag,
      color: Colors.purple,
    ),
    OnboardingPage(
      title: 'Team Collaboration',
      description: 'Work together with your team, share projects, and track collective progress.',
      image: 'assets/images/onboarding_team.png',
      icon: Icons.groups,
      color: Colors.teal,
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemCount: _pages.length,
                itemBuilder: (context, index) {
                  return _buildPage(_pages[index]);
                },
              ),
            ),
            _buildBottomSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildPage(OnboardingPage page) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              color: page.color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(100),
            ),
            child: Icon(
              page.icon,
              size: 80,
              color: page.color,
            ),
          ),
          const SizedBox(height: 40),
          Text(
            page.title,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: page.color,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Text(
            page.description,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 40),
          if (_currentPage == _pages.length - 1) ...[
            _buildFeatureHighlights(),
          ],
        ],
      ),
    );
  }

  Widget _buildFeatureHighlights() {
    final features = [
      'Time tracking with detailed reports',
      'Goal setting and progress monitoring',
      'Team collaboration features',
      'Data backup and synchronization',
      'Advanced analytics and insights',
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Key Features',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          ...features.map((feature) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              children: [
                Icon(
                  Icons.check_circle,
                  color: Colors.green,
                  size: 20,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    feature,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }

  Widget _buildBottomSection() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: [
          _buildPageIndicator(),
          const SizedBox(height: 24),
          if (_currentPage == _pages.length - 1) ...[
            _buildGetStartedButton(),
          ] else ...[
            Row(
              children: [
                TextButton(
                  onPressed: _skipOnboarding,
                  child: const Text('Skip'),
                ),
                const Spacer(),
                ElevatedButton(
                  onPressed: _nextPage,
                  child: const Text('Next'),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildPageIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        _pages.length,
        (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          height: 8,
          width: _currentPage == index ? 24 : 8,
          decoration: BoxDecoration(
            color: _currentPage == index 
                ? _pages[_currentPage].color 
                : Colors.grey[300],
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ),
    );
  }

  Widget _buildGetStartedButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _getStarted ? null : _completeOnboarding,
        style: ElevatedButton.styleFrom(
          backgroundColor: _pages[_currentPage].color,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: _getStarted
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : const Text(
                'Get Started',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
      ),
    );
  }

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _skipOnboarding() {
    _completeOnboarding();
  }

  void _completeOnboarding() async {
    setState(() {
      _getStarted = true;
    });

    try {
      // TODO: Save onboarding completion
      await Future.delayed(const Duration(seconds: 1));
      
      if (mounted) {
        Navigator.of(context).pushReplacementNamed('/dashboard');
      }
    } catch (e) {
      setState(() {
        _getStarted = false;
      });
      
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to complete onboarding. Please try again.'),
        ),
      );
    }
  }
}

/// Onboarding page data class
class OnboardingPage {
  const OnboardingPage({
    required this.title,
    required this.description,
    required this.image,
    required this.icon,
    required this.color,
  });

  final String title;
  final String description;
  final String image;
  final IconData icon;
  final Color color;
}
