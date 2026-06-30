import 'package:flutter/material.dart';

class BottomEp {
  Widget build(BuildContext context) {
    return BottomAppBar(
      elevation: 1.0,
      shape: const CircularNotchedRectangle(),
      color: Theme.of(context).colorScheme.primary,
      child: Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: <Widget>[
          IconButton(
            icon: const Icon(Icons.multitrack_audio_outlined),
            color: Theme.of(context).colorScheme.onPrimary,
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.audio_file_outlined),
            color: Theme.of(context).colorScheme.onPrimary,
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            color: Theme.of(context).colorScheme.onPrimary,
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}

//TODO: Agregar los botones correspondientes a grabación
