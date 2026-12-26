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
                child: Text(arabic ? 'تجربة: +10 XP' : 'Essai : +10 import 'dart:async';
import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(
      title: 'Kids Fit',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.orange),
      home: const HomeScreen(),
    ));

class Step {
  final String icon, ar, fr;
  final int seconds;
  const Step(this.icon, this.ar, this.fr, this.seconds);
}

const steps = [
  Step('🚶', 'تسخين: امشِ في مكانك', 'Échauffement : marche sur place', 60),
  Step('💧', 'راحة: اشرب شوية ماء', 'Repos : bois un peu d’eau', 15),
  Step('🦵', 'سكوات خفيف وبالمهل', 'Petits squats, doucement', 30),
  Step('💧', 'راحة: تنفّس مليح', 'Repos : respire bien', 20),
  Step('💪', 'ضغط على الحائط', 'Pompes contre le mur', 30),
  Step('💧', 'راحة: أنت تقدر!', 'Repos : tu peux le faire !', 20),
  Step('🧘', 'تهدئة: تمدّد بالمهل', 'Retour au calme : étire-toi', 60),
];

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeState();
}

class _HomeState extends State<HomeScreen> {
  bool arabic = true;
  bool done = false;
  int xp = 0;

  String t(String ar, String fr) => arabic ? ar : fr;
  TextDirection get dir => arabic ? TextDirection.rtl : TextDirection.ltr;

  Future<void> start() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => Directionality(
        textDirection: dir,
        child: AlertDialog(
          title: Text(t('قبل ما تبدا', 'Avant de commencer')),
          content: Text(t(
              'لازم واحد كبير يكون موافق. إذا كنت مريض ولا حسّيت بوجع أو دوخة، حبس وقول لوالديك.',
              'Un adulte doit être d’accord. Si tu es malade, ou si tu as mal ou la tête qui tourne, arrête et dis-le à tes parents.')),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(c, false),
                child: Text(t('لا', 'Non'))),
            FilledButton(
                onPressed: () => Navigator.pop(c, true),
                child: Text(t('واجد', 'Je suis prêt'))),
          ],
        ),
      ),
    );
    if (ok != true || !mounted) return;
    final finished = await Navigator.push<bool>(context,
        MaterialPageRoute(builder: (_) => WorkoutScreen(arabic: arabic)));
    if (finished == true && !done) {
      setState(() {
        xp += 50;
        done = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: dir,
      child: Scaffold(
        appBar: AppBar(title: const Text('Kids Fit'), actions: [
          TextButton(
              onPressed: () => setState(() => arabic = !arabic),
              child: Text(t('Français', 'العربية'))),
        ]),
        body: Center(
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            const Text('🦁', style: TextStyle(fontSize: 100)),
            Text(t('مرحبا يا بطل!', 'Salut, champion !'),
                style: const TextStyle(fontSize: 28)),
            Text('XP: $xp', style: const TextStyle(fontSize: 22)),
            const SizedBox(height: 24),
            FilledButton(
                onPressed: start,
                child: Text(t('ابدا حصة اليوم', 'Commencer la séance'))),
            if (done) Text(t('✅ كملت حصة اليوم', '✅ Séance terminée')),
          ]),
        ),
      ),
    );
  }
}

class WorkoutScreen extends StatefulWidget {
  final bool arabic;
  const WorkoutScreen({super.key, required this.arabic});
  @override
  State<WorkoutScreen> createState() => _WorkoutState();
}

class _WorkoutState extends State<WorkoutScreen> {
  int index = 0;
  int left = steps.first.seconds;
  bool paused = false;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (paused) return;
      if (left > 1) {
        setState(() => left--);
      } else if (index < steps.length - 1) {
        setState(() {
          index++;
          left = steps[index].seconds;
        });
      } else {
        timer?.cancel();
        Navigator.pop(context, true);
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final step = steps[index];
    final ar = widget.arabic;
    return Directionality(
      textDirection: ar ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(title: Text('${index + 1} / ${steps.length}')),
        body: Center(
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Text(step.icon, style: const TextStyle(fontSize: 90)),
            Text(ar ? step.ar : step.fr,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 26)),
            Text('$left', style: const TextStyle(fontSize: 72)),
            FilledButton(
                onPressed: () => setState(() => paused = !paused),
                child: Text(paused
                    ? (ar ? 'كمّل' : 'Reprendre')
                    : (ar ? 'وقفة' : 'Pause'))),
          ]),
        ),
      ),
    );
  }
}
}
