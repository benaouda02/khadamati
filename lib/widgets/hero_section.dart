import 'package:flutter/material.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 80),
      color: const Color(0xff0a66c2),
      child: Column(
        children: const [
          Text(
            "ابحث عن أفضل مقدمي الخدمات في منطقتك",
            style: TextStyle(
              fontSize: 32,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 20),
          Text(
            "منصة تواصل مهني جزائرية تربطك مع محترفين موثوقين",
            style: TextStyle(color: Colors.white70),
            textAlign: TextAlign.center,
          )
        ],
      ),
    );
  }
}
