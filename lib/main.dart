import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/navigation_provider.dart';
import 'providers/quote_provider.dart';
import 'pages/home_screen.dart';

void main() {
  runApp(const AbdoulDesignApp());
}

class AbdoulDesignApp extends StatelessWidget {
  const AbdoulDesignApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => NavigationProvider()),
        ChangeNotifierProvider(create: (_) => QuoteProvider()),
      ],
      child: MaterialApp(
        title: 'ABDOUL DESIGN',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: const Color(0xFF0D0D0D),
          primaryColor: const Color(0xFFFFC107),
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
