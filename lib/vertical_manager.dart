import 'package:flutter/material.dart';
import 'package:paint_dart_ui/vertical_box.dart';
import 'package:paint_dart_ui/vertical_manager_render_object.dart';

class VerticalManager extends LeafRenderObjectWidget {
  final List<VerticalBoxConfig> boxes;

  const VerticalManager({required this.boxes, super.key});

  @override
  RenderObject createRenderObject(BuildContext context) {
    return VerticalManagerRenderObject(boxes: boxes);
  }

  @override
  void updateRenderObject(BuildContext context, VerticalManagerRenderObject renderObject) {
    renderObject.boxes = boxes;
  }
}
