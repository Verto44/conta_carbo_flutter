import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import '../extensions/context_extensions.dart';

abstract final class TextMeasurementHelper {
  static double maxHeight({
    required BuildContext context,
    required Iterable<String> texts,
    required TextStyle style,
    required double maxWidth,
  }) {
    var maxHeight = 0.0;
    final painter = TextPainter(
      textDirection: Directionality.of(context),
      textScaler: context.textScaler,
    );
    try {
      for (final text in texts) {
        painter.text = TextSpan(text: text, style: style);
        painter.layout(maxWidth: math.max(1.0, maxWidth));
        maxHeight = math.max(maxHeight, painter.height);
      }
      return maxHeight;
    } finally {
      painter.dispose();
    }
  }
}
