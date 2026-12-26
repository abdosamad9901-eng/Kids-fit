import 'package:flutter/material.dart';

void main() => runApp(const KidsFitApp());

class KidsFitApp extends StatelessWidget {
  const KidsFitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kids Fit',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.orange),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool arabic = true;
  int xp = 0;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: arabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Kids Fit'),
          actions: [
            TextButton(
              onPressed: () => setState(() => arabic = !arabic),
              child: Text(arabic ? 'Français' : 'العربية'),
            ),
          ],
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('🦁', style: TextStyle(fontSize: 100)),
              Text(
                arabic ? 'مرحبا يا بطل!' : 'Salut, champion !',
                style: const TextStyle(fontSize: 28),
              ),
              const SizedBox(height: 16),
              Text('XP: $xp', style: const TextStyle(fontSize: 22)),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: () => setState(() => xp += 10),
                child: Text(arabic ? 'تجربة: +10 XP' : 'Essai : +10 XP'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
