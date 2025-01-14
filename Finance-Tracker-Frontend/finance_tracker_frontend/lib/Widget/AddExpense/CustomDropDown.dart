import 'package:flutter/material.dart';

class CustomDropDown extends StatefulWidget {
  final String labelText;
  final List<String> items;
  final ValueChanged<String?> onChanged;
  final Icon? icon;
  final double? width; // Optional width parameter
  final String? initialValue;

  CustomDropDown({
    required this.labelText,
    required this.items,
    required this.onChanged,
    this.icon,
    this.width, // Optional width parameter
    this.initialValue,
    Key? key,
  }) : super(key: key);

  @override
  _CustomDropDownState createState() => _CustomDropDownState();

  
}

class _CustomDropDownState extends State<CustomDropDown> {
  late String _labelText;
  late List<String> _items;
  String? _selectedValue;

  @override
  void initState() {
    super.initState();
    _labelText = widget.labelText;
    _items = widget.items;
    _selectedValue = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width ?? double.infinity,
      child: DropdownButtonFormField<String>(
        decoration: InputDecoration(
          labelText: _labelText,
          prefixIcon: widget.icon ?? const Icon(Icons.settings),
        ),
        value: _selectedValue,
        items: _items.map((String item) {
          return DropdownMenuItem<String>(
            value: item,
            child: Text(item),
          );
        }).toList(),
        onChanged: (String? newValue) {
          setState(() {
            _selectedValue = newValue;
          });
          widget.onChanged(newValue);
        },
      ),
    );
  }
}
