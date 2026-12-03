import 'package:material_ui/material_ui.dart';

class EpScreen extends StatelessWidget {
  const EpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black87,
      child: GridView.count(
        crossAxisCount: 20,
        children: <Widget>[
          Center(
            child: Icon(
              Icons.fiber_manual_record,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
        ],
      ),
    );
  }
}
