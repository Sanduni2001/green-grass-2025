import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:greengrass/navigation_menu.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/navigation/routes.dart';
import '../controllers/welcome_controller.dart';
import 'package:flutter/services.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final WelcomeController controller = Get.put(WelcomeController());
    final mediaQuery = MediaQuery.of(context);
    final Size size = mediaQuery.size;
    final double height = size.height;
    final double width = size.width;
    final bool isSmallScreen = size.width < 360;

    // Set system overlay style for better immersion
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
    );

    return Scaffold(
      backgroundColor: const Color(0xFF12171D), // Dark background from mockup
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: controller.pageController,
                onPageChanged: controller.changePage,
                itemCount: controller.onboardingPages.length,
                itemBuilder: (context, index) {
                  final page = controller.onboardingPages[index];
                  return _buildOnboardingPage(context, page, mediaQuery);
                },
              ),
            ),
            _buildBottomSection(controller, mediaQuery),
          ],
        ),
      ),
    );
  }

  Widget _buildOnboardingPage(
    BuildContext context,
    OnboardingPage page,
    MediaQueryData mediaQuery,
  ) {
    final size = mediaQuery.size;
    final horizontalPadding = size.width * 0.06;
    final bool isSmallScreen = size.width < 360;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(height: size.height * 0.05),

          // App Logo
          Hero(
            tag: 'app_logo',
            child: Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                color: const Color(0xFF1DB954), // Green color from mockup
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(14),
              child: const Icon(Icons.eco, color: Colors.white, size: 32),
            ),
          ),

          const SizedBox(height: 16),

          // App name
          const Text(
            'GreenGrass',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 0.5,
            ),
          ),

          const SizedBox(height: 8),

          // App tagline
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.3),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'Media Reviews & Ratings',
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF7D8A99), // Muted text color from mockup
                letterSpacing: 0.5,
              ),
            ),
          ),

          SizedBox(height: size.height * 0.06),

          // Feature Card - matching the mockup design
          Container(
            height: size.height * 0.25,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFF1A2129), // Card background from mockup
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Main feature icon
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: const Color(0xFF1DB954).withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    _getMainIcon(page.title),
                    size: 36,
                    color: const Color(0xFF1DB954),
                  ),
                ),

                SizedBox(height: size.height * 0.03),

                // Sub icons row - matching the mockup
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildSubIcon(Icons.favorite),
                    SizedBox(width: size.width * 0.06),
                    _buildSubIcon(Icons.bookmark),
                    SizedBox(width: size.width * 0.06),
                    _buildSubIcon(Icons.notifications),
                  ],
                ),
              ],
            ),
          ),

          SizedBox(height: size.height * 0.03),

          // Title with warning banner
          Column(
            children: [
              // Title
              Text(
                page.title,
                style: TextStyle(
                  fontSize: isSmallScreen ? 20 : 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: size.height * 0.015),

              // Description text
              Text(
                page.description,
                style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xFF7D8A99),
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSubIcon(IconData icon) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: const Color(0xFF1DB954).withOpacity(0.15),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: 20, color: const Color(0xFF1DB954)),
    );
  }

  // Helper method to determine main icon based on page title
  IconData _getMainIcon(String title) {
    if (title.contains("Movies") || title.contains("TV")) {
      return Icons.movie_outlined;
    } else if (title.contains("Books")) {
      return Icons.menu_book_outlined;
    } else if (title.contains("Music")) {
      return Icons.music_note_outlined;
    } else {
      return Icons.movie_outlined; // Default icon
    }
  }

  Widget _buildBottomSection(
    WelcomeController controller,
    MediaQueryData mediaQuery,
  ) {
    final size = mediaQuery.size;
    final bool isSmallScreen = size.width < 360;

    return Container(
      padding: EdgeInsets.symmetric(
        vertical: size.height * 0.025,
        horizontal: size.width * 0.06,
      ),
      decoration: const BoxDecoration(
        color: Color(0xFF1A2129), // Bottom section background from mockup
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Page indicator
          Obx(
            () => Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                controller.onboardingPages.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  height: 8,
                  width: controller.currentPage.value == index ? 24 : 8,
                  decoration: BoxDecoration(
                    color:
                        controller.currentPage.value == index
                            ? const Color(0xFF1DB954)
                            : const Color(0xFF1DB954).withOpacity(0.2),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ),

          SizedBox(height: size.height * 0.03),

          // Auth buttons
          Row(
            children: [
              // Login button
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => Get.toNamed(Routes.login),
                  icon: const Icon(Icons.login_outlined, size: 18),
                  label: const Text('Login'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF1DB954),
                    side: const BorderSide(color: Color(0xFF1DB954), width: 1),
                    padding: EdgeInsets.symmetric(
                      vertical: size.height * 0.018,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),

              SizedBox(width: size.width * 0.04),

              // Register button
              Expanded(
                child: ElevatedButton(
                  onPressed: () => Get.toNamed(Routes.register),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1DB954),
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(
                      vertical: size.height * 0.018,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Register',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: size.height * 0.02),

          // Continue as guest - matching design in mockup
          TextButton.icon(
            onPressed: () => Get.to(const NavigationMenu()),
            icon: const Icon(
              Icons.arrow_forward,
              size: 16,
              color: Color(0xFF7D8A99),
            ),
            label: const Text(
              'Continue as guest',
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF7D8A99),
                fontWeight: FontWeight.w400,
              ),
            ),
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 4),
            ),
          ),
        ],
      ),
    );
  }
}
