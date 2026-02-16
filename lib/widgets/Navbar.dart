import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../screens/auth/login_screen.dart';
import '../screens/auth/register_screen.dart';

class Navbar extends StatelessWidget {
  const Navbar({super.key});

  @override
  Widget build(BuildContext context) {
    final session = Supabase.instance.client.auth.currentSession;
    final user = session?.user;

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

          // يمين: أزرار الحسابات
          if (user == null) ...[
            OutlinedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                );
              },
              child: const Text("تسجيل الدخول"),
            ),
            const SizedBox(width: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const RegisterScreen()),
                );
              },
              child: const Text("انضم مجاناً"),
            ),
          ] else ...[
            // عرض مختصر للمستخدم
            Text(
              user.email ?? "مستخدم",
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(width: 10),
            OutlinedButton(
              onPressed: () async {
                await Supabase.instance.client.auth.signOut();
                // لإجبار Navbar على إعادة البناء في الويب/الصفحة الحالية
                if (context.mounted) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const Scaffold(body: SizedBox())),
                  );
                }
              },
              child: const Text("خروج"),
            ),
          ],
        ],
      ),
    );
  }
}
