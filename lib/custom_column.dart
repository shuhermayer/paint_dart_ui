import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class CustomColumn extends MultiChildRenderObjectWidget {
  const CustomColumn({required super.children, super.key});

  @override
  RenderObject createRenderObject(BuildContext context) {
    return CustomColumnRenderObject();
  }
}

class CustomColumnParentData extends ContainerBoxParentData<RenderBox> {}

class CustomColumnRenderObject extends RenderBox
    with
        ContainerRenderObjectMixin<RenderBox, CustomColumnParentData>,
        RenderBoxContainerDefaultsMixin<RenderBox, CustomColumnParentData> {
  @override
  void setupParentData(RenderBox child) {
    if (child.parentData is! CustomColumnParentData) {
      child.parentData = CustomColumnParentData();
    }
  }

  @override
  void performLayout() {
    double paddingTop = 0;
    double maxChildWidth = 0;

    final childConstraints = BoxConstraints(
      minWidth: 0,
      minHeight: 0,
      maxWidth: constraints.maxWidth,
      maxHeight: constraints.maxHeight,
    );

    RenderBox? child = firstChild;

    while (child != null) {
      child.layout(childConstraints, parentUsesSize: true);
      final childParentData = child.parentData! as CustomColumnParentData;
      childParentData.offset = Offset(0, paddingTop);
      paddingTop += child.size.height;

      if (child.size.width > maxChildWidth) {
        maxChildWidth = child.size.width;
      }

      child = childParentData.nextSibling;
    }

    size = constraints.constrain(Size(maxChildWidth, paddingTop));
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    defaultPaint(context, offset);
  }

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) {
    return defaultHitTestChildren(result, position: position);
  }
}
