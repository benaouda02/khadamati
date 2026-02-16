import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'core/theme.dart';
import 'screens/home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://tvbrcfwswhujankirxzf.supabase.co',
    anonKey: 'sb_publishable_XPc5Qu3JfvsJZp5ex8uH3Q_JaiScsN4',
  );

  runApp(const KhadamatiApp());
}

class KhadamatiApp extends StatelessWidget {
  const KhadamatiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'خدماتي',
      theme: AppTheme.lightTheme,
      home: const HomeScreen(),
    );
  }
}
