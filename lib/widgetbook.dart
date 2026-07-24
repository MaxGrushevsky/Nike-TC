import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';

import 'widgetbook/directories.dart';

void main() {
  runApp(const NikeTcWidgetbook());
}

/// Isolated Storybook (Widgetbook) entry point for Nike TC widgets.
///
/// Run with:
/// ```bash
/// flutter run -t lib/widgetbook.dart
/// ```
class NikeTcWidgetbook extends StatelessWidget {
  const NikeTcWidgetbook({super.key});

  static ThemeData get _nikeTheme => ThemeData(
        textTheme: Typography.blackMountainView.apply(fontFamily: 'Oswald'),
        primaryTextTheme: Typography.blackMountainView.apply(
          fontFamily: 'Oswald',
        ),
        useMaterial3: true,
      );

  @override
  Widget build(BuildContext context) {
    return Widgetbook.material(
      directories: widgetbookDirectories,
      addons: [
        MaterialThemeAddon(
          themes: [
            WidgetbookTheme(name: 'Nike Light', data: _nikeTheme),
          ],
        ),
        ViewportAddon([
          Viewports.none,
          IosViewports.iPhone13,
          IosViewports.iPhoneSE,
          IosViewports.iPad,
          AndroidViewports.samsungGalaxyS20,
        ]),
        AlignmentAddon(initialAlignment: Alignment.center),
        InspectorAddon(),
      ],
    );
  }
}
