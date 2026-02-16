import 'package:flutter/material.dart';

class Navbar extends StatelessWidget {
  const Navbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            "خدماتي",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xff0a66c2),
            ),
          ),
          Row(
            children: [
              TextButton(onPressed: () {}, child: const Text("الرئيسية")),
              TextButton(onPressed: () {}, child: const Text("استكشاف الخدمات")),
              TextButton(onPressed: () {}, child: const Text("كيفية العمل")),
            ],
          ),
          Row(
            children: [
              OutlinedButton(
                onPressed: () {},
                child: const Text("تسجيل الدخول"),
              ),
              const SizedBox(width: 10),
              ElevatedButton(
                onPressed: () {},
                child: const Text("انضم مجاناً"),
              )
            ],
          )
        ],
      ),
    );
  }
}
