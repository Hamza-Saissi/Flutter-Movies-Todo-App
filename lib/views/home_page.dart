import 'package:material_ui/material_ui.dart';
import '../models/task.dart';
import '../models/user.dart';
import 'movies_page.dart';
import 'todo_page.dart';

class HomePage extends StatefulWidget {
  final User user;
  final VoidCallback onLogout;
  const HomePage({super.key, required this.user, required this.onLogout});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Task> tasks = [];
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      _buildDashboard(),
      const MoviesPage(),
      TodoPage(tasks: tasks),
    ];

    return Scaffold(
      body: pages[_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) => setState(() => _currentIndex = index),
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Accueil',
          ),
          const NavigationDestination(
            icon: Icon(Icons.movie_outlined),
            selectedIcon: Icon(Icons.movie),
            label: 'Movies',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: tasks.isNotEmpty,
              label: Text('${tasks.length}'),
              child: const Icon(Icons.checklist_outlined),
            ),
            selectedIcon: const Icon(Icons.checklist),
            label: 'To-do List',
          ),
        ],
      ),
    );
  }

  Widget _buildDashboard() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Watchlist', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            tooltip: 'Se déconnecter',
            icon: const Icon(Icons.logout, color: Colors.red),
            onPressed: widget.onLogout,
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              decoration: const BoxDecoration(
                gradient: LinearGradient(colors: [Color(0xFF311B92), Color(0xFF5E35B1)]),
              ),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.white,
                child: Text(
                  widget.user.getInitials(),
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF5E35B1)),
                ),
              ),
              accountName: Text(widget.user.name),
              accountEmail: Text(widget.user.email),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Accueil'),
              onTap: () { Navigator.pop(context); setState(() => _currentIndex = 0); },
            ),
            ListTile(
              leading: const Icon(Icons.movie),
              title: const Text('Movies'),
              onTap: () { Navigator.pop(context); setState(() => _currentIndex = 1); },
            ),
            ListTile(
              leading: const Icon(Icons.checklist),
              title: const Text('To-do List'),
              onTap: () { Navigator.pop(context); setState(() => _currentIndex = 2); },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text('Logout', style: TextStyle(color: Colors.red)),
              onTap: () { Navigator.pop(context); widget.onLogout(); },
            ),
          ],
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [Color(0xFF311B92), Color(0xFF7E57C2)]),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Hello, ${widget.user.name}', style: const TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    const Text('Pick your next movie and keep the plans moving.', style: TextStyle(color: Colors.white70)),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Card(
                child: ListTile(
                  contentPadding: const EdgeInsets.all(16),
                  leading: const CircleAvatar(backgroundColor: Color(0xFFEDE7F6), child: Icon(Icons.movie_filter, color: Color(0xFF5E35B1))),
                  title: const Text('Discover movies', style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: const Text('Browse top rated titles'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () => setState(() => _currentIndex = 1),
                ),
              ),
              const SizedBox(height: 12),
              Card(
                child: ListTile(
                  contentPadding: const EdgeInsets.all(16),
                  leading: const CircleAvatar(backgroundColor: Color(0xFFFBE9E7), child: Icon(Icons.check_circle, color: Color(0xFFFF7043))),
                  title: const Text('My plans', style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('${tasks.length} saved tasks'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () => setState(() => _currentIndex = 2),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}