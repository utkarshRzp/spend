import 'dart:math';
import 'package:flutter/material.dart';

class TagChips extends StatefulWidget {
  final List<String> tags;
  final void Function(String) onTagDeleted;

  TagChips({
    required this.tags,
    required this.onTagDeleted,
  });

  @override
  _TagChipsState createState() => _TagChipsState();
}

class _TagChipsState extends State<TagChips> {
  late Map<String, Color> _tagColors;

  @override
  void initState() {
    super.initState();
    _initializeTagColors();
  }

  void _initializeTagColors() {
    _tagColors = {};
    for (var tag in widget.tags) {
      _tagColors[tag] = _generateRandomColor();
    }
  }

  @override
  void didUpdateWidget(TagChips oldWidget) {
    super.didUpdateWidget(oldWidget);
    for (var tag in widget.tags) {
      if (!_tagColors.containsKey(tag)) {
        _tagColors[tag] = _generateRandomColor();
      }
    }
    // Clean up colors for deleted tags
    final tagsToRemove = _tagColors.keys.where((tag) => !widget.tags.contains(tag)).toList();
    for (var tag in tagsToRemove) {
      _tagColors.remove(tag);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      children: widget.tags.map((tag) {
        return Chip(
          label: Text(tag),
          onDeleted: () => widget.onTagDeleted(tag),
          backgroundColor: _tagColors[tag],
        );
      }).toList(),
    );
  }

  Color _generateRandomColor() {
    final Random random = Random();
    return Color.fromARGB(
      255,
      150 + random.nextInt(56), // Red value (200-255)
      150 + random.nextInt(56), // Green value (200-255)
      150 + random.nextInt(56), // Blue value (200-255)
    );
  }
}
