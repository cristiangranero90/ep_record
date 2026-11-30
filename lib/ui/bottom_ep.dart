import 'package:material_ui/material_ui.dart';

class BottomEp extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;

  const BottomEp({
    super.key,
    required this.selectedIndex,
    required this.onDestinationSelected,
  });

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: selectedIndex,
      onDestinationSelected: onDestinationSelected,
      backgroundColor: Theme.of(context).colorScheme.surface,
      elevation: 1.0,
      destinations: const <NavigationDestination>[
        NavigationDestination(
          icon: Icon(Icons.multitrack_audio),
          label: 'Record',
        ),
        NavigationDestination(icon: Icon(Icons.audio_file), label: 'Files'),
        NavigationDestination(icon: Icon(Icons.settings), label: 'Settings'),
      ],
    );
  }
}
