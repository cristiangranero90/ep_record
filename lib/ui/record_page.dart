import 'package:ep_record/providers/record_provider.dart';
import 'package:ep_record/ui/utils/sound_wave.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class RecordPage extends StatelessWidget {
  const RecordPage({super.key});

  @override
  Widget build(BuildContext context) {
    final recordProvider = context.watch<RecordProvider>();
    return ListView(
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            squareButton(
              context,
              () {
                recordProvider.startRecording();
              },
              "RECORD",
              Colors.deepOrange[300],
            ),
            squareButton(context, () {}, "PAUSE", Colors.grey[200]),
            squareButton(
              context,
              () {
                recordProvider.stopRecording();
              },
              "STOP",
              Colors.grey[200],
            ),
            Text("is recording: ${recordProvider.isRecording}"),
          ],
        ),
        SizedBox(
          height: 200,
          width: double.maxFinite,
          child: ValueListenableBuilder(
            valueListenable: recordProvider.record.currentVolume,
            builder: (context, value, child) {
              return TweenAnimationBuilder<double>(
                // Interpola suavemente el valor en 50 milisegundos para evitar saltos bruscos
                tween: Tween<double>(
                  begin: 0.0,
                  end: recordProvider.isRecording ? value : 0.0,
                ),
                duration: const Duration(milliseconds: 60),
                builder: (context, animatedVolume, child) {
                  return CustomPaint(
                    painter: SoundWavePainter(
                      volume: animatedVolume,
                      barColor: recordProvider.isRecording
                          ? Theme.of(context).colorScheme.onPrimary
                          : Colors.grey,
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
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
        textStyle: Theme.of(context).textTheme.labelMedium,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(10),
        ),
      ),
      child: Text(s),
    );
  }
}
