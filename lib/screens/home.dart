import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Domis'),
        leading: Builder(
          builder: (context) {
            return IconButton(
              onPressed: Scaffold.of(context).openDrawer,
              icon: const Icon(Icons.menu),
            );
          },
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(8),
        child: <Widget>[
          Text("home"),
          Text("domis"),
          Text("pending"),
          Text("Record"),
        ][_selectedIndex],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text("User Data"),
            ),
            ListTile(
              title: const Text("Notifications"),
              leading: const Icon(Icons.notifications),
              onTap: null,
            ),
            ListTile(
              title: const Text("Turn"),
              leading: const Icon(Icons.queue),
              onTap: null,
            ),
            Divider(height: 10),
            ListTile(
              title: const Text("Message"),
              leading: const Icon(Icons.message),
              onTap: null,
            ),
            ListTile(
              title: const Text("Cuadres Diarios"),
              leading: const Icon(Icons.list),
              onTap: null,
            ),
            Divider(height: 10),
            ListTile(
              title: const Text("About"),
              leading: const Icon(Icons.question_mark_outlined),
              onTap: null,
            ),
            ListTile(
              title: const Text("Privacy Politics"),
              leading: const Icon(Icons.privacy_tip),
              onTap: null,
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.motorcycle), label: 'Domis'),
          NavigationDestination(
            icon: Icon(Icons.pending_actions),
            label: 'Pending',
          ),
          NavigationDestination(icon: Icon(Icons.checklist), label: 'Record'),
        ],
        selectedIndex: _selectedIndex,
        backgroundColor: Theme.of(context).primaryColorDark,
        onDestinationSelected: _onItemTapped,
      ),
    );
  }
}
