import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class NavBar extends StatelessWidget {
  const new({super.key, required this._navigationShell});

  final StatefulNavigationShell _navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _navigationShell,
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.grey[100],
        currentIndex: _navigationShell.currentIndex,
        onTap: (index) => _navigationShell.goBranch(index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Каталог'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Профиль'),
        ],
      ),
    );
  }
}
