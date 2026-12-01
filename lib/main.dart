import 'package:ep_record/providers/player_provider.dart';
import 'package:ep_record/providers/record_provider.dart';
import 'package:ep_record/ui/bottom_ep.dart';
import 'package:ep_record/ui/files_page.dart';
import 'package:ep_record/ui/rail_ep.dart';
import 'package:ep_record/ui/record_page.dart';
import 'package:ep_record/ui/settings_page.dart';
import 'package:ep_record/ui/theme.dart';
import 'package:ep_record/ui/util.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:record/record.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => RecordProvider()),
        ChangeNotifierProvider(create: (_) => PlayerProvider()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    final brightness = View.of(context).platformDispatcher.platformBrightness;

    // Retrieves the default theme for the platform
    //TextTheme textTheme = Theme.of(context).textTheme;

    // Use with Google Fonts package to use downloadable fonts
    TextTheme textTheme = createTextTheme(context, "Roboto Flex", "Quicksand");

    MaterialTheme theme = MaterialTheme(textTheme);
    return MaterialApp(
      title: 'Flutter Demo',
      theme: brightness == Brightness.light ? theme.light() : theme.dark(),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _selectedIndex = 0;
  List<String> titulosPagina = [
    'record audio',
    'audio files',
    'audio settings',
  ];
  @override
  void dispose() {
    // TODO: implement dispose

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    bool isWidth = MediaQuery.of(context).size.width <= 600;
    Widget? bottomApp = isWidth
        ? BottomEp(
            selectedIndex: _selectedIndex,
            onDestinationSelected: (index) {
              setState(() {
                _selectedIndex = index;
              });
            },
          )
        : null;

    Widget? railApp = !isWidth
        ? RailEp(
            selectedIndex: _selectedIndex,
            onDestinationSelected: (index) {
              setState(() {
                _selectedIndex = index;
              });
            },
          )
        : null;
    PreferredSizeWidget? topBar = isWidth
        ? AppBar(
            title: Text(titulosPagina[_selectedIndex]),
            backgroundColor: Theme.of(context).colorScheme.surface,
            elevation: 2.0,
            titleTextStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: Theme.of(context).colorScheme.primary,
            ),
          )
        : null;

    final pages = <Widget>[
      RecordPage(),
      FilesPage().build(context),
      SettingsPage().build(context),
    ];

    return Scaffold(
      bottomNavigationBar: bottomApp,
      appBar: topBar,

      body: SafeArea(
        minimum: const EdgeInsets.all(10.0),
        child: Row(
          children: [
            ?railApp,
            Expanded(
              child: IndexedStack(index: _selectedIndex, children: pages),
            ),
          ],
        ),
      ),
    );
  }
}
