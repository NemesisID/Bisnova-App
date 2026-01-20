import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'onboarding.dart';

void main() {
  runApp(const BisnovaApp());
}

class BisnovaApp extends StatelessWidget {
  const BisnovaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bisnova',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF407BFF)),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  VideoPlayerController? _controller;
  bool _isVideoReady = false;

  @override
  void initState() {
    super.initState();
    _initializeVideo();
  }

  _initializeVideo() async {
    try {
      _controller = VideoPlayerController.asset(
        'assets/SplashScreen/SplashScreen.mp4',
      );
      await _controller!.initialize();

      setState(() {
        _isVideoReady = true;
      });

      await _controller!.play();

      // Go to home when video ends
      _controller!.addListener(() {
        if (_controller!.value.position == _controller!.value.duration) {
          _goToHome();
        }
      });
    } catch (e) {
      // If video fails, go to home after delay
      print('Video error: $e');
      Future.delayed(const Duration(seconds: 3), () {
        if (mounted) _goToHome();
      });
    }
  }

  _goToHome() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const OnboardingPage()),
    );
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child:
            _isVideoReady && _controller != null
                ? AspectRatio(
                  aspectRatio: _controller!.value.aspectRatio,
                  child: VideoPlayer(_controller!),
                )
                : Container(), // Empty container instead of loading
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bisnova'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Welcome to Bisnova',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Text('Your business app starts here!'),
          ],
        ),
      ),
    );
  }
}
