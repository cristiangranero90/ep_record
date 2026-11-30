import 'package:material_ui/material_ui.dart';

class RailEp extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;

  const RailEp({
    super.key,
    required this.selectedIndex,
    required this.onDestinationSelected,
  });

  @override
  Widget build(BuildContext context) {
    return NavigationRail(
      selectedIndex: selectedIndex,
      onDestinationSelected: onDestinationSelected,
      labelType: NavigationRailLabelType.all,
      mainAxisAlignment: MainAxisAlignment.start,
      groupAlignment: -1.0,
      elevation: 1.0,
      backgroundColor: Theme.of(context).colorScheme.surface,
      leading: Text('EP record', style: TextStyle(fontWeight: FontWeight.bold)),
      destinations: const [
        NavigationRailDestination(
          icon: Icon(Icons.multitrack_audio),
          label: Text('Record'),
        ),
        NavigationRailDestination(
          icon: Icon(Icons.audio_file),
          label: Text('Files'),
        ),
        NavigationRailDestination(
          icon: Icon(Icons.settings),
          label: Text('Settings'),
        ),
      ],
    );
  }
}
