import 'package:flutter/material.dart';
import '../auth/login_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() =>
      _OnboardingScreenState();
}

class _OnboardingScreenState
    extends State<OnboardingScreen> {
  final PageController _controller =
  PageController();

  int currentPage = 0;

  final List<Map<String, dynamic>> pages = [
    {
      'icon': Icons.search,
      'title': 'Recherchez',
      'description':
      'Trouvez facilement le terrain idéal.',
    },
    {
      'icon': Icons.calendar_month,
      'title': 'Réservez',
      'description':
      'Réservez en quelques clics.',
    },
    {
      'icon': Icons.dashboard,
      'title': 'Gérez',
      'description':
      'Suivez vos réservations et paiements.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: pages.length,
                onPageChanged: (index) {
                  setState(() {
                    currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  return Padding(
                    padding:
                    const EdgeInsets.all(30),
                    child: Column(
                      mainAxisAlignment:
                      MainAxisAlignment.center,
                      children: [
                        Icon(
                          pages[index]['icon'],
                          size: 120,
                          color: Colors.white,
                        ),
                        const SizedBox(
                            height: 40),
                        Text(
                          pages[index]['title'],
                          textAlign:
                          TextAlign.center,
                          style:
                          const TextStyle(
                            fontSize: 32,
                            fontWeight:
                            FontWeight.bold,
                            color:
                            Colors.white,
                          ),
                        ),
                        const SizedBox(
                            height: 20),
                        Text(
                          pages[index]
                          ['description'],
                          textAlign:
                          TextAlign.center,
                          style:
                          const TextStyle(
                            fontSize: 18,
                            color:
                            Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            Padding(
              padding:
              const EdgeInsets.all(30),
              child: SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    if (currentPage < 2) {
                      _controller.nextPage(
                        duration:
                        const Duration(
                          milliseconds: 300,
                        ),
                        curve:
                        Curves.easeInOut,
                      );
                    } else {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                          const LoginScreen(),
                        ),
                      );
                    }
                  },
                  child: Text(
                    currentPage == 2
                        ? 'Commencer'
                        : 'Suivant',
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}