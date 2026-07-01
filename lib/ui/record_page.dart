import 'package:flutter/material.dart';

class RecordPage extends StatefulWidget {
  const RecordPage({super.key});

  @override
  _RecordPageState createState() => _RecordPageState();
}

class _RecordPageState extends State<RecordPage> {
  List<String> items = ["aac", "wav", "flac"];
  String itemSelected = "aac";

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Text(
              'record audio',
              textAlign: TextAlign.start,
              style: Theme.of(context).textTheme.headlineLarge,
            ),
          ],
        ),
        Container(
          color: Colors.black54,
          height: 200.0,
          padding: EdgeInsets.all(8.0),
          child: Center(
            child: Text(
              'waiting',
              style: Theme.of(
                context,
              ).textTheme.displayLarge?.copyWith(color: Colors.white),
            ),
          ),
        ), // Placeholder for audio waveform or visualization

        SizedBox(height: 20.0), // Spacer between the title and buttons
        //Buttons for recording, pausing, and selecting audio source
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                // Implement start recording functionality
              },
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
                backgroundColor: Theme.of(
                  context,
                ).colorScheme.tertiaryContainer,
                padding: EdgeInsets.symmetric(vertical: 1.0, horizontal: 1.0),
                elevation: 8.0,
                fixedSize: Size(80.0, 80.0),
              ),
              child: Text('rec', style: Theme.of(context).textTheme.titleLarge),
            ),
            ElevatedButton(
              onPressed: () {
                // Implement start recording functionality
              },
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
                backgroundColor: Theme.of(context).colorScheme.surfaceContainer,
                padding: EdgeInsets.symmetric(vertical: 1.0, horizontal: 1.0),
                elevation: 8.0,
                fixedSize: Size(80.0, 80.0),
              ),
              child: Text(
                'pause',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),

            Column(
              children: [
                Text(
                  'select an audio codec:',
                  textAlign: TextAlign.start,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                DropdownButton<String>(
                  elevation: 8,

                  dropdownColor: Theme.of(context).colorScheme.surface,
                  style: Theme.of(context).textTheme.titleLarge,
                  value: itemSelected,
                  icon: Icon(
                    Icons.arrow_drop_down,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  items: items.map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      itemSelected = newValue!;
                    });
                  },
                ),
              ],
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [],
        ),
      ],
    );
  }
}
