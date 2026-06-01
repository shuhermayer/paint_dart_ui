import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class CustomBox extends LeafRenderObjectWidget {
  final Color color;
  final Size defaultSize;
  final Size swappedSize;

  const CustomBox({required this.color, required this.defaultSize, required this.swappedSize, super.key});

  @override
  RenderObject createRenderObject(BuildContext context) {
    return CustomBoxRenderObject(color: color, defaultSize: defaultSize, swappedSize: swappedSize);
  }

  @override
  void updateRenderObject(BuildContext context, CustomBoxRenderObject renderObject) {
    renderObject
      ..color = color
      ..defaultSize = defaultSize
      ..swappedSize = swappedSize;
  }
}

class CustomBoxRenderObject extends RenderBox {
  Color _color;
  Size _defaultSize;
  Size _swappedSize;
  bool _isSwapped = false;

  CustomBoxRenderObject({required Color color, required Size defaultSize, required Size swappedSize})
    : _color = color,
      _defaultSize = defaultSize,
      _swappedSize = swappedSize;

  Color get color => _color;

  set color(Color value) {
    if (_color == value) {
      return;
    }

    _color = value;
    markNeedsPaint();
  }

  Size get defaultSize => _defaultSize;

  set defaultSize(Size value) {
    if (_defaultSize == value) {
      return;
    }

    _defaultSize = value;
    markNeedsLayout();
  }

  Size get swappedSize => _swappedSize;

  set swappedSize(Size value) {
    if (_swappedSize == value) {
      return;
    }

    _swappedSize = value;
    markNeedsLayout();
  }

  Size get _currentdefaultSize {
    return _isSwapped ? _swappedSize : _defaultSize;
  }

  @override
  void performLayout() {
    size = constraints.constrain(_currentdefaultSize);
  }

  @override
  bool hitTestSelf(Offset position) {
    return true;
  }

  @override
  void handleEvent(PointerEvent event, HitTestEntry entry) {
    if (event is PointerDownEvent) {
      _isSwapped = !_isSwapped;
      markNeedsLayout();
    }
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    final paint = Paint()..color = _color;

    context.canvas.drawRect(offset & size, paint);
  }
}
