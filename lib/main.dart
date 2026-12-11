import 'package:flutter/material.dart';

void main() => runApp(const ZemaWengelApp());

class ZemaWengelApp extends StatefulWidget {
  const ZemaWengelApp({super.key});

  @override
  State<ZemaWengelApp> createState() => _ZemaWengelAppState();
}

class _ZemaWengelAppState extends State<ZemaWengelApp> {
  ThemeMode _themeMode = ThemeMode.system;

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF9B6A16);
    return MaterialApp(
      title: 'Zema Wengel',
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: seed),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFFFFBF4),
        appBarTheme: const AppBarTheme(backgroundColor: Color(0xFFFFFBF4)),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: seed, brightness: Brightness.dark),
        useMaterial3: true,
      ),
      home: HomeScreen(onToggleTheme: _toggleTheme),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.onToggleTheme});
  final VoidCallback onToggleTheme;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  static const _pages = [
    LibraryPage(),
    ScripturePage(),
    StudioPage(),
    CalendarPage(),
  ];
  static const _titles = ['Library', 'Scripture', 'Studio', 'Calendar'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(children: [
          const Icon(Icons.auto_awesome, color: Color(0xFF9B6A16)),
          const SizedBox(width: 10),
          Text('Zema Wengel · ${_titles[_selectedIndex]}'),
        ]),
        actions: [
          IconButton(
            tooltip: 'Toggle light and dark theme',
            onPressed: widget.onToggleTheme,
            icon: const Icon(Icons.brightness_6_outlined),
          ),
        ],
      ),
      body: SafeArea(child: _pages[_selectedIndex]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.library_music_outlined), selectedIcon: Icon(Icons.library_music), label: 'Library'),
          NavigationDestination(icon: Icon(Icons.menu_book_outlined), selectedIcon: Icon(Icons.menu_book), label: 'Scripture'),
          NavigationDestination(icon: Icon(Icons.graphic_eq_outlined), selectedIcon: Icon(Icons.graphic_eq), label: 'Studio'),
          NavigationDestination(icon: Icon(Icons.event_outlined), selectedIcon: Icon(Icons.event), label: 'Calendar'),
        ],
      ),
    );
  }
}

class LibraryPage extends StatelessWidget {
  const LibraryPage({super.key});

  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text('Welcome', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 8),
          const Text('A respectful space for Ethiopian Orthodox Tewahedo Zema, Mezmur, Qine, and spiritual learning.'),
          const SizedBox(height: 20),
          const _FeatureCard(
            icon: Icons.search,
            title: 'Explore the library',
            subtitle: 'Find approved recordings by title, artist, or Zema mode.',
            tag: 'Content catalog coming soon',
          ),
          const _FeatureCard(
            icon: Icons.queue_music,
            title: 'Your listening',
            subtitle: 'Playlists and favorites will be available when catalog services are connected.',
            tag: 'Prototype',
          ),
          const SizedBox(height: 8),
          Text('Ge’ez · Ezel · Araray', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Text('The app will only publish content with appropriate permission and attribution.', style: Theme.of(context).textTheme.bodyMedium),
        ],
      );
}

class ScripturePage extends StatelessWidget {
  const ScripturePage({super.key});

  @override
  Widget build(BuildContext context) => const _PlaceholderPage(
        icon: Icons.menu_book,
        title: 'Scripture and prayer',
        message: 'Licensed and reviewed Bible text, Agpeya prayers, and verse links will be added after source permissions and theological review are confirmed.',
      );
}

class StudioPage extends StatelessWidget {
  const StudioPage({super.key});

  @override
  Widget build(BuildContext context) => const _PlaceholderPage(
        icon: Icons.graphic_eq,
        title: 'Audio studio',
        message: 'The first milestone is a local single-track recorder. Multi-track sessions and effects require native audio-engine work and device testing.',
      );
}

class CalendarPage extends StatelessWidget {
  const CalendarPage({super.key});

  @override
  Widget build(BuildContext context) => const _PlaceholderPage(
        icon: Icons.event,
        title: 'Feasts and fasting',
        message: 'A reviewed calendar with fasting periods and feast days will be available when a trusted calendar source is selected.',
      );
}

class _PlaceholderPage extends StatelessWidget {
  const _PlaceholderPage({required this.icon, required this.title, required this.message});
  final IconData icon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) => Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Icon(icon, size: 52, color: Theme.of(context).colorScheme.primary),
              const SizedBox(height: 16),
              Text(title, style: Theme.of(context).textTheme.headlineSmall, textAlign: TextAlign.center),
              const SizedBox(height: 10),
              Text(message, textAlign: TextAlign.center),
            ]),
          ),
        ),
      );
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({required this.icon, required this.title, required this.subtitle, required this.tag});
  final IconData icon;
  final String title;
  final String subtitle;
  final String tag;

  @override
  Widget build(BuildContext context) => Card(
        margin: const EdgeInsets.only(top: 14),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(icon, color: Theme.of(context).colorScheme.primary),
            const SizedBox(width: 14),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 6),
              Text(subtitle),
              const SizedBox(height: 10),
              Chip(label: Text(tag)),
            ])),
          ]),
        ),
      );
}
