import 'package:ep_record/providers/player_provider.dart';
import 'package:ep_record/providers/record_provider.dart';
import 'package:ep_record/ui/utils/sound_wave.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:record/record.dart';

class RecordPage extends StatelessWidget {
  const RecordPage({super.key});

  @override
  Widget build(BuildContext context) {
    final recordProvider = context.watch<RecordProvider>();
    final playerProvider = context.watch<PlayerProvider>();

    //InputDevice? inputSelected = recordProvider.devices().value.firstOrNull;
    String pauseButton = recordProvider.isPaused ? "RESUME" : "PAUSE";
    InputDevice? selectedDevice = recordProvider.selectedInput.value;

    //TODO: Button play isn't working
    var buttonPlay = playerProvider.isPlaying
        ? Icon(Icons.stop_circle_rounded)
        : Icon(Icons.play_arrow_rounded);

    void functionPlay(path) {
      playerProvider.isPlaying
          ? playerProvider.stopAudio()
          : playerProvider.playAudio(path);
    }

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(2.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Material(
              elevation: 10,
              borderRadius: BorderRadius.circular(10),
              child: Container(
                padding: EdgeInsets.all(4),
                //color: Theme.of(context).colorScheme.inverseSurface,
                height: 100,
                width: double.maxFinite,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Theme.of(context).colorScheme.inverseSurface,
                ),
                child: Stack(
                  alignment: AlignmentGeometry.bottomCenter,
                  children: [
                    ValueListenableBuilder(
                      valueListenable: recordProvider.wavePoints(),
                      builder: (context, pointsList, child) {
                        return SvgPicture.asset(
                          "lib/ui/images/screen.svg",
                          fit: BoxFit.fitWidth,
                          colorFilter: ColorFilter.saturation(
                            pointsList.isEmpty ? 0 : pointsList.last,
                          ),
                          width: double.infinity,
                        );
                      },
                    ),
                    ValueListenableBuilder<List<double>>(
                      valueListenable: recordProvider.wavePoints(),
                      builder: (context, pointsList, child) {
                        return Center(
                          child: CustomPaint(
                            size: Size(MediaQuery.of(context).size.width, 60),
                            painter: SoundWavePainter(
                              points: pointsList,
                              waveColor: Theme.of(context).colorScheme.tertiary,
                            ),
                          ),
                        );
                      },
                    ),
                    Row(
                      //mainAxisSize: MainAxisSize.max,
                      spacing: 20,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      //verticalDirection: VerticalDirection.down,
                      children: [
                        Text(
                          "file: ${recordProvider.fileFormat() ?? "None"}",
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: Colors.white70),
                        ),
                        Flexible(
                          child: Text(
                            "device: ${recordProvider.devices().value.isNotEmpty ? recordProvider.devices().value.first.label : "None"}",
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            softWrap: true,
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(color: Colors.white70),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 10),
            Row(
              spacing: 10,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                squareButton(
                  context,
                  () {
                    recordProvider.startRecording();
                  },
                  "RECORD",
                  Colors.deepOrange[300],
                ),
                squareButton(
                  context,
                  () {
                    recordProvider.pause();
                  },
                  pauseButton,
                  pauseButton == "PAUSE"
                      ? Colors.grey[200]
                      : Colors.deepPurple[200],
                ),
                squareButton(
                  context,
                  () {
                    recordProvider.stopRecording();
                  },
                  "STOP",
                  Colors.grey[200],
                ),
                squareButton(
                  context,
                  () {
                    if (!recordProvider.isRecording) {
                      recordProvider.getDevice();
                      showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            title: Text(
                              "available devices",
                              style: Theme.of(context).textTheme.headlineSmall,
                            ),
                            content: SizedBox(
                              width: 250,
                              height: 200,
                              child: Consumer<RecordProvider>(
                                builder: (context, provider, _) {
                                  final deviceList = provider.devices().value;
                                  if (deviceList.isEmpty) {
                                    return const Center(
                                      child: CircularProgressIndicator(),
                                    );
                                  }
                                  return RadioGroup<InputDevice>(
                                    groupValue: provider.selectedInput.value,
                                    onChanged: (device) {
                                      if (device != null) {
                                        provider.setDevice(device);
                                      }
                                    },
                                    child: ListView.builder(
                                      itemCount: deviceList.length,
                                      itemBuilder: (context, index) {
                                        final device = deviceList[index];
                                        return RadioListTile<InputDevice>(
                                          value: device,
                                          title: Text(
                                            "ID: ${device.id} Device: ${device.label}",
                                            style: Theme.of(
                                              context,
                                            ).textTheme.bodySmall,
                                          ),
                                        );
                                      },
                                    ),
                                  );
                                },
                              ),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text("Close"),
                              ),
                            ],
                          );
                        },
                      );
                    }
                  },
                  "INPUT",
                  Colors.grey[200],
                ),

                SizedBox(height: 10),
                Divider(thickness: 1),
                SizedBox(height: 10),
                Text(
                  "Latest files recordered",
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                SizedBox(height: 10),

                ValueListenableBuilder(
                  valueListenable: recordProvider.audioFiles(),
                  builder: (context, data, child) {
                    if (data.isEmpty) {
                      return Text(
                        "No files recorderer yet",
                        style: Theme.of(context).textTheme.bodySmall,
                      );
                    }
                    return ListView.builder(
                      itemCount: data.length,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        return Column(
                          children: [
                            fileButton(
                              () {
                                functionPlay(data[index]);
                              },
                              data[index],
                              playerProvider.isPlaying
                                  ? Icon(Icons.stop_circle_rounded)
                                  : Icon(Icons.play_arrow_rounded),

                              context,
                            ).animate().fadeIn(
                              duration: Duration(milliseconds: 500),
                            ),
                            SizedBox(height: 10),
                          ],
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Material fileButton(
    VoidCallback function,
    String audioTitle,
    Icon icon,
    BuildContext context,
  ) {
    return Material(
      elevation: 1,
      borderRadius: BorderRadius.circular(2),
      shadowColor: Theme.of(context).colorScheme.onSurface,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        mainAxisSize: MainAxisSize.max,
        spacing: 10,
        children: [
          IconButton(
            onPressed: function,
            style: IconButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(2),
              ),
            ),
            icon: icon,
          ),
          Expanded(
            child: Text(
              audioTitle,
              style: Theme.of(context).textTheme.bodySmall,
              overflow: TextOverflow.ellipsis,
              //softWrap: true,
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.more_horiz),
            style: IconButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(2),
              ),
            ),
          ),
        ],
      ),
    );
  }

  ElevatedButton squareButton(
    BuildContext context,
    VoidCallback function,
    String s, [
    Color? backColor,
  ]) {
    return ElevatedButton(
      onPressed: function,
      style: ElevatedButton.styleFrom(
        elevation: 10,
        fixedSize: Size(80, 80),
        backgroundColor: backColor,
        padding: EdgeInsets.all(12),
        alignment: Alignment.topCenter,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(10),
        ),
      ),
      child: Text(
        s,
        style: Theme.of(
          context,
        ).textTheme.bodySmall?.copyWith(color: Colors.black87),
      ),
    );
  }
}
