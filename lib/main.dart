import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'calendar/ec_calendar_service.dart';
import 'localization/app_localizations.dart';
import 'studio/studio_api.dart';

void main() => runApp(const ZemaWengelApp());

const _gold = Color(0xFFD0A454);
const _background = Color(0xFF100D0A);
const _surface = Color(0xFF211A12);

class ZemaWengelApp extends StatefulWidget {
  const ZemaWengelApp({super.key});

  @override
  State<ZemaWengelApp> createState() => _ZemaWengelAppState();
}

class _ZemaWengelAppState extends State<ZemaWengelApp> {
  Locale _locale = const Locale('en');

  @override
  Widget build(BuildContext context) {
    final colorScheme =
        ColorScheme.fromSeed(
          seedColor: _gold,
          brightness: Brightness.dark,
          surface: _surface,
        ).copyWith(
          primary: _gold,
          onPrimary: const Color(0xFF251A08),
          secondary: const Color(0xFFB88C4A),
          surface: _surface,
        );

    return MaterialApp(
      title: 'Zema Wengel',
      debugShowCheckedModeBanner: false,
      locale: _locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: colorScheme,
        scaffoldBackgroundColor: _background,
        cardTheme: CardThemeData(
          color: _surface,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: Color(0xFF443624)),
          ),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: _background,
          foregroundColor: Color(0xFFF4E8D3),
          surfaceTintColor: Colors.transparent,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF19140F),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFF59472E)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFF59472E)),
          ),
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: const Color(0xFF17120D),
          indicatorColor: const Color(0xFF55401F),
          labelTextStyle: WidgetStateProperty.resolveWith(
            (states) => TextStyle(
              color: states.contains(WidgetState.selected)
                  ? _gold
                  : const Color(0xFFB8AA95),
              fontSize: 12,
            ),
          ),
        ),
      ),
      home: HomeScreen(
        locale: _locale,
        onLocaleChanged: (locale) => setState(() => _locale = locale),
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    required this.locale,
    required this.onLocaleChanged,
    super.key,
  });

  final Locale locale;
  final ValueChanged<Locale> onLocaleChanged;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final tabs = [
      strings.library,
      strings.scripture,
      strings.studio,
      strings.calendar,
    ];
    final pages = const [
      LibraryPage(),
      ScripturePage(),
      StudioPage(),
      CalendarPage(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: _gold, width: 1.4),
                color: const Color(0xFF2A2116),
              ),
              child: const Icon(Icons.auto_awesome, color: _gold, size: 21),
            ),
            const SizedBox(width: 11),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Zema Wengel',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
                ),
                Text(
                  tabs[_selectedIndex],
                  style: const TextStyle(
                    color: Color(0xFFB8AA95),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          PopupMenuButton<Locale>(
            tooltip: strings.language,
            initialValue: widget.locale,
            onSelected: widget.onLocaleChanged,
            icon: const Icon(Icons.language),
            itemBuilder: (context) => [
              _languageItem(const Locale('en'), 'English'),
              _languageItem(const Locale('am'), 'አማርኛ'),
              _languageItem(const Locale('ti'), 'ትግርኛ'),
              _languageItem(const Locale('om'), 'Afaan Oromoo'),
            ],
          ),
        ],
      ),
      body: SafeArea(
        child: IndexedStack(index: _selectedIndex, children: pages),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) =>
            setState(() => _selectedIndex = index),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.library_music_outlined),
            selectedIcon: const Icon(Icons.library_music),
            label: strings.library,
          ),
          NavigationDestination(
            icon: const Icon(Icons.menu_book_outlined),
            selectedIcon: const Icon(Icons.menu_book),
            label: strings.scripture,
          ),
          NavigationDestination(
            icon: const Icon(Icons.graphic_eq_outlined),
            selectedIcon: const Icon(Icons.graphic_eq),
            label: strings.studio,
          ),
          NavigationDestination(
            icon: const Icon(Icons.event_outlined),
            selectedIcon: const Icon(Icons.event),
            label: strings.calendar,
          ),
        ],
      ),
    );
  }

  PopupMenuItem<Locale> _languageItem(Locale locale, String name) =>
      PopupMenuItem(value: locale, child: Text(name));
}

class LibraryPage extends StatelessWidget {
  const LibraryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          strings.welcome,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 8),
        Text(strings.welcomeDescription),
        const SizedBox(height: 20),
        _FeatureCard(
          icon: Icons.search,
          title: strings.exploreLibrary,
          subtitle: strings.exploreDescription,
          tag: strings.catalogSoon,
        ),
        _FeatureCard(
          icon: Icons.queue_music,
          title: strings.yourListening,
          subtitle: strings.yourListeningDescription,
          action: OutlinedButton.icon(
            onPressed: () => ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(strings.syncUnavailable))),
            icon: const Icon(Icons.sync),
            label: Text(strings.syncFavorites),
          ),
        ),
        const SizedBox(height: 22),
        Text(
          'Ge’ez · Ezel · Araray',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        Text(
          strings.rightsNotice,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }
}

class ScripturePage extends StatelessWidget {
  const ScripturePage({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    return _InfoPage(
      icon: Icons.menu_book,
      title: strings.scriptureTitle,
      message: strings.scriptureMessage,
    );
  }
}

class StudioPage extends StatefulWidget {
  const StudioPage({super.key});

  @override
  State<StudioPage> createState() => _StudioPageState();
}

class _StudioPageState extends State<StudioPage> {
  final _promptController = TextEditingController();
  final _lyricsController = TextEditingController();
  final _api = StudioApi();
  String? _audioName;
  Uint8List? _audioBytes;
  int _audioSize = 0;
  String _kignit = '4th Kignit (Ezel)';
  bool _submitting = false;

  static const _kignits = [
    '4th Kignit (Ezel)',
    'Tizita',
    'Ambasel',
    'Anchi Hoye',
    'Bati Major',
    'Bati Minor',
  ];

  @override
  void dispose() {
    _promptController.dispose();
    _lyricsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          strings.studioTitle,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 8),
        Text(strings.studioDescription),
        const SizedBox(height: 20),
        OutlinedButton.icon(
          onPressed: _submitting ? null : _pickAudio,
          icon: const Icon(Icons.upload_file),
          label: Text(
            _audioName == null
                ? strings.tapToUpload
                : '$_audioName · ${_formatBytes(_audioSize)}',
          ),
          style: OutlinedButton.styleFrom(
            minimumSize: const Size.fromHeight(62),
            foregroundColor: _gold,
            side: const BorderSide(color: _gold),
          ),
        ),
        const SizedBox(height: 18),
        TextField(
          controller: _promptController,
          minLines: 3,
          maxLines: 5,
          textCapitalization: TextCapitalization.sentences,
          decoration: InputDecoration(
            labelText: strings.promptLabel,
            hintText: strings.promptHint,
            alignLabelWithHint: true,
          ),
        ),
        const SizedBox(height: 14),
        TextField(
          controller: _lyricsController,
          minLines: 4,
          maxLines: 8,
          textCapitalization: TextCapitalization.sentences,
          decoration: InputDecoration(
            labelText: strings.lyricsLabel,
            hintText: strings.lyricsHint,
            alignLabelWithHint: true,
          ),
        ),
        const SizedBox(height: 18),
        Text(
          strings.kignitLabel,
          style: Theme.of(context).textTheme.titleSmall,
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          initialValue: _kignit,
          decoration: InputDecoration(labelText: strings.kignitLabel),
          items: _kignits
              .map((mode) => DropdownMenuItem(value: mode, child: Text(mode)))
              .toList(),
          onChanged: _submitting
              ? null
              : (mode) {
                  if (mode != null) setState(() => _kignit = mode);
                },
        ),
        const SizedBox(height: 14),
        Text(
          strings.assistiveAudioNotice,
          style: Theme.of(context).textTheme.bodySmall
              ?.copyWith(color: const Color(0xFFB8AA95)),
        ),
        const SizedBox(height: 20),
        FilledButton.icon(
          onPressed: _submitting ? null : _submit,
          icon: _submitting
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.graphic_eq),
          label: Text(strings.convertAudio),
          style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(54)),
        ),
      ],
    );
  }

  Future<void> _pickAudio() async {
    final strings = AppLocalizations.of(context);
    try {
      final result = await FilePicker.pickFiles(type: FileType.audio);
      if (!mounted || result.isEmpty) return;
      final file = result.single;
      final bytes = await file.readAsBytes();
      final length = await file.length();
      if (!mounted) return;
      setState(() {
        _audioName = file.name;
        _audioBytes = bytes;
        _audioSize = length ?? bytes.length;
      });
    } on Exception {
      if (!mounted) return;
      _showMessage(strings.audioPickerFailed);
    }
  }

  Future<void> _submit() async {
    final strings = AppLocalizations.of(context);
    final audioName = _audioName;
    final audioBytes = _audioBytes;
    if (audioName == null || audioBytes == null) {
      _showMessage(strings.selectAudioFirst);
      return;
    }
    if (_lyricsController.text.trim().isEmpty) {
      _showMessage(strings.addLyricsFirst);
      return;
    }
    setState(() => _submitting = true);
    try {
      final job = await _api.submit(
        filename: audioName,
        bytes: audioBytes,
        prompt: _promptController.text.trim(),
        lyrics: _lyricsController.text.trim(),
        kignit: _kignit,
      );
      if (!mounted) return;
      _showMessage(strings.conversionQueued(job.id));
    } on StudioApiException catch (error) {
      if (!mounted) return;
      _showMessage(_studioErrorMessage(strings, error.kind));
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  String _studioErrorMessage(AppLocalizations strings, StudioApiError kind) {
    switch (kind) {
      case StudioApiError.notConfigured:
        return strings.backendNotConfigured;
      case StudioApiError.invalidResponse:
        return strings.backendInvalidResponse;
      case StudioApiError.requestFailed:
        return strings.conversionFailed;
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  String _formatBytes(int bytes) {
    if (bytes < 1024 * 1024) return '${(bytes / 1024).ceil()} KB';
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }
}

class CalendarPage extends StatelessWidget {
  const CalendarPage({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final now = DateTime.now();
    final ethiopianYear = EthiopianCalendarService.ethiopianYearAt(now);
    final calendar = EthiopianCalendarService.eventsForEthiopianYear(
      ethiopianYear,
    );
    final fasts = calendar.where((event) => event.isFasting).toList();
    final feasts = calendar.where((event) => !event.isFasting).toList();

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          strings.calendarTitle,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 6),
        Text(strings.ethiopianYear(ethiopianYear)),
        const SizedBox(height: 18),
        _CalendarSection(
          title: strings.fastingPeriods,
          icon: Icons.restaurant_outlined,
          events: fasts,
          strings: strings,
        ),
        const SizedBox(height: 18),
        _CalendarSection(
          title: strings.feastDays,
          icon: Icons.event_outlined,
          events: feasts,
          strings: strings,
        ),
        const SizedBox(height: 18),
        Text(
          strings.calendarMethodNotice,
          style: Theme.of(context).textTheme.bodySmall
              ?.copyWith(color: const Color(0xFFB8AA95)),
        ),
      ],
    );
  }
}

class _CalendarSection extends StatelessWidget {
  const _CalendarSection({
    required this.title,
    required this.icon,
    required this.events,
    required this.strings,
  });

  final String title;
  final IconData icon;
  final List<EthiopianCalendarEvent> events;
  final AppLocalizations strings;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          Icon(icon, color: _gold),
          const SizedBox(width: 9),
          Text(title, style: Theme.of(context).textTheme.titleLarge),
        ],
      ),
      const SizedBox(height: 8),
      for (final event in events)
        Card(
          child: ListTile(
            leading: const Icon(Icons.calendar_month, color: _gold),
            title: Text(strings.calendarEvent(event.nameKey)),
            subtitle: Text(_eventDate(event.start, event.end)),
          ),
        ),
    ],
  );

  String _eventDate(DateTime start, DateTime end) {
    final startDate = _date(start);
    if (start == end) return startDate;
    return '$startDate – ${_date(end)}';
  }

  String _date(DateTime date) =>
      '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
}

class _InfoPage extends StatelessWidget {
  const _InfoPage({
    required this.icon,
    required this.title,
    required this.message,
  });

  final IconData icon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) => Center(
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 520),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 52, color: _gold),
            const SizedBox(height: 16),
            Text(
              title,
              style: Theme.of(context).textTheme.headlineSmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            Text(message, textAlign: TextAlign.center),
          ],
        ),
      ),
    ),
  );
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.tag,
    this.action,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String? tag;
  final Widget? action;

  @override
  Widget build(BuildContext context) => Card(
    margin: const EdgeInsets.only(top: 14),
    child: Padding(
      padding: const EdgeInsets.all(18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: _gold),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 6),
                Text(subtitle),
                if (tag != null) ...[
                  const SizedBox(height: 10),
                  Chip(label: Text(tag!)),
                ],
                if (action != null) ...[const SizedBox(height: 14), action!],
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
