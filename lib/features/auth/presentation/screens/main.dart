import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pmusic/core/extensions/color_extension.dart';
import 'package:pmusic/features/song/presentation/screens/downloads.dart';
import 'package:pmusic/features/song/presentation/screens/home.dart';
import 'package:pmusic/features/song/presentation/screens/queue.dart';
import 'package:pmusic/shared/widgets/animation/slide_up.dart';
import 'package:pmusic/shared/widgets/snack_bar/snack_bar.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> with TickerProviderStateMixin {
  int currentIndex = 0;
  DateTime? lastBackPressTime;
  final screens = const [HomeScreen(), DownloadsScreen(), QueueScreen()];

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: false,
    onPopInvokedWithResult: (didPop, result) {
      if (didPop) return;
      if (currentIndex != 0) {
        setState(() {
          currentIndex = 0;
        });

        return;
      }

      if (lastBackPressTime == null ||
          DateTime.now().difference(lastBackPressTime!) > const Duration(seconds: 2)) {
        lastBackPressTime = DateTime.now();

        showInfoSnackBar(context, 'Chiqish uchun ikki marta bosing');

        return;
      }

      SystemNavigator.pop();
    },
    child: Scaffold(
      body: IndexedStack(index: currentIndex, children: screens),
      bottomNavigationBar: SlideUpFadeTransition(
        child: BottomNavigationBar(
          onTap: (index) => setState(() => currentIndex = index),
          showSelectedLabels: false,
          showUnselectedLabels: false,
          selectedItemColor: context.colors.green400,
          unselectedItemColor: context.colors.black300,
          currentIndex: currentIndex,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
            BottomNavigationBarItem(icon: Icon(Icons.download), label: ''),
            BottomNavigationBarItem(icon: Icon(Icons.queue), label: ''),
          ],
        ),
      ),
    ),
  );
}
