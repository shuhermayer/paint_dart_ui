import 'package:flutter/material.dart';

class VerticalBox {
  final Color color;
  final Size defaultSize;
  final Size swappedSize;

  Size size = Size.zero;
  Offset offset = Offset.zero;

  bool _isSwapped = false;

  VerticalBox({required this.color, required this.defaultSize, required this.swappedSize});

  factory VerticalBox.fromConfig(VerticalBoxConfig config) {
    return VerticalBox(color: config.color, defaultSize: config.defaultSize, swappedSize: config.swappedSize);
  }

  Size get currentdefaultSize {
    return _isSwapped ? swappedSize : defaultSize;
  }

  void measure(BoxConstraints constraints) {
    size = constraints.constrain(currentdefaultSize);
  }

  void paint(Canvas canvas, Offset parentOffset) {
    final paint = Paint()..color = color;

    canvas.drawRect(parentOffset + offset & size, paint);
  }

  bool hitTest(Offset position) {
    final rect = offset & size;
    return rect.contains(position);
  }

  void swapSize() {
    _isSwapped = !_isSwapped;
  }
}

class VerticalBoxConfig {
  final Color color;
  final Size defaultSize;
  final Size swappedSize;

  const VerticalBoxConfig({required this.color, required this.defaultSize, required this.swappedSize});
}
