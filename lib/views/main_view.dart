import 'package:flutter/material.dart';
import 'package:signals/signals_flutter.dart';
import 'package:mytraveldiary/pages/globe_page.dart';
import 'package:mytraveldiary/pages/calendar_page.dart';
import 'package:mytraveldiary/pages/list_page.dart';

// Main View
// ---------------------------
class MainView extends StatefulWidget {
  const MainView({super.key});

  @override
  State<StatefulWidget> createState() => _MainViewState();
}

class _MainViewState extends State<MainView> {
  FlutterSignal<int> pageIndex = signal(0);

  @override
  Widget build(BuildContext context) => Watch((context) {
    Widget bodyWidget;
    switch (pageIndex.value) {
      case 0:
        bodyWidget = const ListPage();
        break;
      case 1:
        bodyWidget = const GlobePage();
        break;
      case 2:
        bodyWidget = const CalendarPage();
        break;
      default:
        bodyWidget = const Placeholder();
    }

    return Scaffold(
      backgroundColor: const Color(0xFF0C0A12),
      body: bodyWidget,
      bottomNavigationBar: BottomNavBar(pageIndex: pageIndex),
    );
  });
}

// Bottom Navbar
// ---------------------------
class BottomNavBar extends StatelessWidget {
  final FlutterSignal<int> pageIndex;

  const BottomNavBar({super.key, required this.pageIndex});

  @override
  Widget build(BuildContext context) => Watch((context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: pageIndex.value,
      backgroundColor: const Color(0xFF0C0A12),
      selectedItemColor: const Color(0xFFAFA9EC),
      unselectedItemColor: Colors.white24,
      showSelectedLabels: false,
      showUnselectedLabels: false,
      onTap: (newIndex) => pageIndex.value = newIndex,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.list), label: 'List'),
        BottomNavigationBarItem(icon: Icon(Icons.public), label: 'Globe'),
        BottomNavigationBarItem(
          icon: Icon(Icons.calendar_today),
          label: 'Calendar',
        ),
      ],
    );
  });
}

// Routing
// ---------------------------

// Route<void> routeToJournalEntry(String entryId) {
//   return _slideRoute(JournalEntryPage(entryId: entryId));
// }

// Route<void> routeToJournalComposer() {
//   return _slideRoute(const JournalComposerPage());
// }

// PageRouteBuilder<void> _slideRoute(Widget page) {
//   return PageRouteBuilder(
//     pageBuilder: (context, animation, secondaryAnimation) => page,
//     transitionsBuilder: (context, animation, secondaryAnimation, child) {
//       const begin = Offset(1.0, 0.0);
//       const end = Offset.zero;
//       const curve = Curves.ease;
//       final tween = Tween(
//         begin: begin,
//         end: end,
//       ).chain(CurveTween(curve: curve));
//       return SlideTransition(position: animation.drive(tween), child: child);
//     },
//   );
// }
