import 'package:flutter/material.dart';
// Keeping Firebase packages in project, but not using them here
import '../services/auth_service.dart';
import 'search_screen.dart';
import 'recommended_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;

  final screens = const [SearchScreen(), RecommendedScreen()];

  Future<String?> getUserName() async {
    final user = AuthService.currentUser.value;
    if (user == null) return null;
    return "${user.firstName} ${user.lastName}";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: FutureBuilder<String?>(
          future: getUserName(),
          builder: (context, snap) {
            if (snap.connectionState == ConnectionState.waiting) {
              return const Text("Loading...");
            }
            if (!snap.hasData || snap.data == null) {
              return const Text("Books Library");
            }
            return Text("Welcome, " + snap.data!);
          },
        ),
        actions: [
          IconButton(
            onPressed: () => AuthService.signOut(),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: screens[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.search), label: "Search"),
          NavigationDestination(icon: Icon(Icons.star), label: "Recommended"),
        ],
      ),
    );
  }
}
