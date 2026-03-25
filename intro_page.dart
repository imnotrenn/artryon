import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:artryon_thesis/pages/home_page.dart';

class IntroPage extends StatefulWidget {
  const IntroPage({super.key});

  @override
  State<IntroPage> createState() => _IntroPageState();
}

class _IntroPageState extends State<IntroPage>
    with TickerProviderStateMixin { 
  late AnimationController _introController;
  late AnimationController _shakeController;
  late Animation<double> _logoScale;
  late Animation<double> _logoFade;
  late Animation<double> _textFade;
  late Animation<Offset> _buttonSlide;
  late Animation<double> _buttonFade;

  bool _isAccepted = false;
  bool _isLoading = false;
  bool _showWarning = false;

  @override
  void initState() {
    super.initState();

    // Intro animations
    _introController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );

    _logoScale = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(
        parent: _introController,
        curve: const Interval(0.0, 0.4, curve: Curves.easeOut),
      ),
    );
    _logoFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _introController,
        curve: const Interval(0.0, 0.4, curve: Curves.easeIn),
      ),
    );
    _textFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _introController,
        curve: const Interval(0.3, 0.7, curve: Curves.easeIn),
      ),
    );
    _buttonSlide = Tween<Offset>(begin: const Offset(0, 0.5), end: Offset.zero)
        .animate(CurvedAnimation(
      parent: _introController,
      curve: const Interval(0.6, 1.0, curve: Curves.easeOut),
    ));
    _buttonFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _introController,
        curve: const Interval(0.6, 1.0, curve: Curves.easeIn),
      ),
    );

    _introController.forward();

    // Shake animation for warning
    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    _loadPolicyAcceptance();
  }

  @override
  void dispose() {
    _introController.dispose();
    _shakeController.dispose();
    super.dispose();
  }

  Future<void> _loadPolicyAcceptance() async {
    final prefs = await SharedPreferences.getInstance();
    final accepted = prefs.getBool('policy_accepted') ?? false;
    if (mounted) {
      setState(() {
        _isAccepted = accepted;
      });
    }
  }

  void _showPolicyDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Data Privacy Policy'),
        content: const SingleChildScrollView(
          child: Text(
            'Your data privacy is important to us. This app collects only the information necessary to provide our services. We do not share your personal data with third parties without your consent. By accepting, you agree to our data handling practices as described in our full privacy policy.\n\n'
            'For more details, please visit our website. zapateriahub.com',
            style: TextStyle(fontSize: 14),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context, true);
            },
            child: const Text('Accept'),
          ),
        ],
      ),
    ).then((accepted) async {
      if (accepted == true) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool('policy_accepted', true);
        if (mounted) {
          setState(() {
            _isAccepted = true;
            _showWarning = false; // hide warning if it was showing
          });
        }
      }
    });
  }

  void _triggerWarning() {
    setState(() {
      _showWarning = true;
    });
    _shakeController.forward(from: 0.0);
    // Automatically hide warning after 3 seconds
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted && _showWarning) {
        setState(() {
          _showWarning = false;
        });
      }
    });
  }

  void _navigateToHome() {
    if (!_isAccepted) {
      _triggerWarning();
      return;
    }

    setState(() => _isLoading = true);
    Future.delayed(const Duration(milliseconds: 300), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) => const HomePage(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            const begin = 0.0;
            const end = 1.0;
            const curve = Curves.easeInOut;
            var fadeAnimation = Tween(begin: begin, end: end).animate(
              CurvedAnimation(parent: animation, curve: curve),
            );
            var scaleAnimation = Tween(begin: 0.8, end: 1.0).animate(
              CurvedAnimation(parent: animation, curve: curve),
            );
            return FadeTransition(
              opacity: fadeAnimation,
              child: ScaleTransition(scale: scaleAnimation, child: child),
            );
          },
          transitionDuration: const Duration(milliseconds: 600),
        ),
      );
    });
  }

  Widget _buildWarning() {
    if (!_showWarning) return const SizedBox.shrink();

    return AnimatedBuilder(
      animation: _shakeController,
      builder: (context, child) {
        final shakeValue = Tween<double>(begin: 0.0, end: 10.0).animate(
          CurvedAnimation(parent: _shakeController, curve: Curves.elasticOut),
        ).value;
        return Transform.translate(
          offset: Offset(shakeValue, 0),
          child: child,
        );
      },
      child: Container(
        margin: const EdgeInsets.only(top: 16),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.red.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.warning, color: Colors.red, size: 18),
            SizedBox(width: 8),
            Text(
              'Please accept the Data Privacy Policy first.',
              style: TextStyle(color: Colors.red, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Animated Logo
              AnimatedBuilder(
                animation: _introController,
                builder: (context, child) {
                  return Opacity(
                    opacity: _logoFade.value,
                    child: Transform.scale(
                      scale: _logoScale.value,
                      child: Padding(
                        padding: const EdgeInsets.all(45.0),
                        child: Image.asset(
                          'lib/images/ZapateriaLogoR1.png',
                          height: 200,
                        ),
                      ),
                    ),
                  );
                },
              ),

              // Animated Text Group
              AnimatedBuilder(
                animation: _introController,
                builder: (context, child) {
                  return Opacity(
                    opacity: _textFade.value,
                    child: Column(
                      children: [
                        const Text(
                          'Zapateria',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 28,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 28),
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 40),
                          child: Text(
                            'The Philippines\' First Creative Hub For Footwear Design and Development',
                            style: TextStyle(
                              fontSize: 16,
                              fontStyle: FontStyle.italic,
                              color: Colors.grey,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),

              const SizedBox(height: 40),

              // Checkbox with privacy policy
              AnimatedBuilder(
                animation: _introController,
                builder: (context, child) {
                  return Opacity(
                    opacity: _buttonFade.value,
                    child: SlideTransition(
                      position: _buttonSlide,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Checkbox(
                            value: _isAccepted,
                            onChanged: (value) {
                              if (value == true) {
                                _showPolicyDialog();
                              } else {
                                setState(() => _isAccepted = false);
                              }
                            },
                          ),
                          GestureDetector(
                            onTap: () => _showPolicyDialog(),
                            child: const Text(
                              'I agree to the Data Privacy Policy',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 20),

              // Browse Now Button
              AnimatedBuilder(
                animation: _introController,
                builder: (context, child) {
                  return Opacity(
                    opacity: _buttonFade.value,
                    child: SlideTransition(
                      position: _buttonSlide,
                      child: Column(
                        children: [
                          GestureDetector(
                            onTap: _isLoading ? null : _navigateToHome,
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              padding: const EdgeInsets.all(25),
                              width: 350,
                              child: Center(
                                child: _isLoading
                                    ? const CircularProgressIndicator(color: Colors.white)
                                    : const Text(
                                        'Browse Now',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 18,
                                        ),
                                      ),
                              ),
                            ),
                          ),
                          // Warning message below button
                          _buildWarning(),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}