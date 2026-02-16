import 'package:flutter/material.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xff2c3e50),
      padding: const EdgeInsets.all(40),
      width: double.infinity,
      child: const Column(
        children: [
          Text(
            "خدماتي",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 10),
          Text(
            "منصة جزائرية لربط العملاء بمقدمي الخدمات المحليين",
            style: TextStyle(color: Colors.white70),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 20),
          Text(
            "© 2024 جميع الحقوق محفوظة",
            style: TextStyle(color: Colors.white54),
          )
        ],
      ),
    );
  }
}
