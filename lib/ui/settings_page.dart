import 'package:flutter/material.dart';

class SettingsPage {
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
              'record settings',
              textAlign: TextAlign.start,
              style: Theme.of(context).textTheme.headlineLarge,
            ),
          ],
        ),
      ],
    );
  }
}
