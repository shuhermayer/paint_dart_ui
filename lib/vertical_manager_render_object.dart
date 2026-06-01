import 'package:flutter/rendering.dart';

import 'package:paint_dart_ui/vertical_box.dart';

class VerticalManagerRenderObject extends RenderBox {
  List<VerticalBox> _boxes;

  VerticalManagerRenderObject({required List<VerticalBoxConfig> boxes})
    : _boxes = boxes.map(VerticalBox.fromConfig).toList();

  set boxes(List<VerticalBoxConfig> value) {
    _boxes = value.map(VerticalBox.fromConfig).toList();
    markNeedsLayout();
  }

  @override
  void performLayout() {
    double paddingTop = 0;
    double maxWidth = 0;

    final boxConstraints = BoxConstraints(
      minWidth: 0,
      minHeight: 0,
      maxWidth: constraints.maxWidth,
      maxHeight: constraints.maxHeight,
    );

    for (final box in _boxes) {
      box.measure(boxConstraints);

      box.offset = Offset(0, paddingTop);

      paddingTop += box.size.height;

      if (box.size.width > maxWidth) {
        maxWidth = box.size.width;
      }
    }

    size = constraints.constrain(Size(maxWidth, paddingTop));
  }

  @override
  bool hitTestSelf(Offset position) {
    return true;
  }

  @override
  void handleEvent(PointerEvent event, covariant BoxHitTestEntry entry) {
    if (event is! PointerDownEvent) {
      return;
    }

    final position = entry.localPosition;

    for (final box in _boxes.reversed) {
      if (box.hitTest(position)) {
        box.swapSize();
        markNeedsLayout();
        return;
      }
    }
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    for (final box in _boxes) {
      box.paint(context.canvas, offset);
    }
  }
}
