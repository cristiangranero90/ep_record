import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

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
      spacing: 5.0, // Adjust the spacing between children as needed
      children: <Widget>[
        tittle(context),

        // Placeholder for audio waveform or visualization
        SizedBox(height: 20.0), // Spacer between the title and buttons

        EpScreen(),
        //EpScreen(), // Custom widget for audio visualization
        // Buttons for recording, pausing, and selecting audio source
        SizedBox(height: 20.0), // Spacer between the title and buttons
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: 20.0, // Adjust the spacing between buttons as needed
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
                padding: EdgeInsets.zero,
                elevation: 18.0,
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
                padding: EdgeInsets.zero,
                elevation: 18.0,
                fixedSize: Size(80.0, 80.0),
              ),
              child: Text(
                'pause',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),

            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisSize: MainAxisSize.max,
              spacing:
                  10.0, // Adjust the spacing between the text and dropdown as needed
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
        Divider(
          color: Theme.of(context).colorScheme.primary,
          thickness: 1.0,
          radius: BorderRadius.circular(1.0),
        ), // Divider between buttons and file list
        LatestRecords(),
      ],
    );
  }

  Row tittle(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        Text(
          'record audio',
          textAlign: TextAlign.start,
          style: Theme.of(context).textTheme.headlineLarge,
        ),
      ],
    );
  }
}

class LatestRecords extends StatelessWidget {
  const LatestRecords({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [],
    );
  }
}

class EpScreen extends StatelessWidget {
  const EpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black87,
      padding: EdgeInsets.all(2.0),
      height: 200.0, // Adjust the height as needed
      width: double.infinity, // Make it take the full width
      child: Center(
        child: Stack(
          children: [
            SvgPicture.asset(
              'lib/ui/images/screen.svg',
              semanticsLabel: 'Audio Visualization',
              fit: BoxFit.cover,
              width: double.infinity,
              placeholderBuilder: (BuildContext context) => Container(
                padding: const EdgeInsets.all(1),
                child: const CircularProgressIndicator(),
              ),
            ),
            Center(
              //TODO: Audio visualizer waveform
              child: Text(
                'Audio Visualization Placeholder',
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
