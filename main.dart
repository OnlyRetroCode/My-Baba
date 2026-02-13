import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const LoveLetterApp());
}

class LoveLetterApp extends StatelessWidget {
  const LoveLetterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FOR MY BABA ONLY',
      theme: ThemeData(fontFamily: 'Georgia'),
      home: const LovePage(),
    );
  }
}

class LovePage extends StatefulWidget {
  const LovePage({super.key});

  @override
  State<LovePage> createState() => _LovePageState();
}

class _LovePageState extends State<LovePage>
    with SingleTickerProviderStateMixin {

  bool showLetter = false;

  late AnimationController controller;
  late Animation<double> fade;
  late Animation<Offset> slide;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    fade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: controller, curve: Curves.easeIn),
    );

    slide = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: controller, curve: Curves.easeOut),
    );
  }

  void revealLove() {
    setState(() => showLetter = true);
    controller.forward();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFE4E9),
      body: Stack(
        children: [
          const FloatingHearts(),

          Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (!showLetter)
                    ElevatedButton(
                      onPressed: revealLove,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.pink,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 40,
                          vertical: 18,
                        ),
                      ),
                      child: const Text(
                        "Open My Heart 💌",
                        style: TextStyle(fontSize: 18),
                      ),
                    ),

                  if (showLetter)
                    FadeTransition(
                      opacity: fade,
                      child: SlideTransition(
                        position: slide,
                        child: Container(
                          margin: const EdgeInsets.all(20),
                          padding: const EdgeInsets.all(30),
                          width: 500,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.pink.withOpacity(0.3),
                                blurRadius: 25,
                                offset: const Offset(0, 12),
                              ),
                            ],
                          ),
                          child: const Text(
  "My Beloved,\n\n"

  "I know these past few weeks I have been busy, and I didn’t always make "
  "enough time saimo. I hope you still love me the same as before. It took "
  "time making this, and I truly hope you appreciate it. Thank you for your "
  "patience, your understanding, and for staying even when things were not "
  "always perfect.\n\n"

  "Thank you for the times that sometimes, sa relationship natin, I didn’t "
  "give you enough saimo. I know I have my shortcomings, but I want you to "
  "know that my intentions have always been pure and full of love for you. "
  "Hopefully, we will continue to grow together, learn together, and choose "
  "each other every single day.\n\n"

  "Thank you for loving me and for always having my back as much as possible. "
  "Thank you for everything that you have done para sa akin, baba. Your care, "
  "your support, and your love mean more to me than words can fully express. "
  "You are my comfort, my safe place, and my greatest blessing.\n\n"

  "This Valentine’s Day, I want you to know how deeply thankful I am for you. "
  "Thank you for your love, your patience, and your unwavering presence in my "
  "life. Loving you is something I will always be grateful for, today and "
  "every day that follows.\n\n"

  "I promise to keep trying, to keep improving, and to keep loving you better "
  "with every day that passes. You are treasured, you are appreciated, and "
  "you are deeply loved.\n\n"

  "Happy Valentine’s Day, my baba.\n\n"
  "Troy loves you always ❤️",
  textAlign: TextAlign.center,
  style: TextStyle(
    fontSize: 18,
    height: 1.6,
  ),
),

                           
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/* ======================
   Floating Hearts Effect
   ====================== */
class FloatingHearts extends StatelessWidget {
  const FloatingHearts({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: List.generate(15, (index) {
        final random = Random();
        final left = random.nextDouble() * MediaQuery.of(context).size.width;
        final delay = random.nextInt(5000);

        return Positioned(
          left: left,
          bottom: -50,
          child: HeartAnimation(delay: delay),
        );
      }),
    );
  }
}

class HeartAnimation extends StatefulWidget {
  final int delay;
  const HeartAnimation({super.key, required this.delay});

  @override
  State<HeartAnimation> createState() => _HeartAnimationState();
}

class _HeartAnimationState extends State<HeartAnimation>
    with SingleTickerProviderStateMixin {

  late AnimationController controller;
  late Animation<double> animation;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    );

    animation = Tween<double>(begin: 0, end: -700).animate(
      CurvedAnimation(parent: controller, curve: Curves.easeOut),
    );

    Future.delayed(Duration(milliseconds: widget.delay), () {
      controller.repeat();
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, animation.value),
          child: const Icon(
            Icons.favorite,
            color: Colors.pinkAccent,
            size: 26,
          ),
        );
      },
    );
  }
}


