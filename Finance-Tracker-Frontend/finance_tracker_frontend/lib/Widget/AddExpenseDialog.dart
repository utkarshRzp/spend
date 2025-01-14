import 'package:finance_tracker_frontend/Widget/AddExpense/CustomDropDown.dart';
import 'package:finance_tracker_frontend/Widget/AddExpense/DateTimeSelector.dart';
import 'package:finance_tracker_frontend/Widget/AddExpense/TagChips.dart';
import 'package:finance_tracker_frontend/Widget/CustomTextField.dart';
import 'package:flutter/material.dart';

class AddExpenseDialog extends StatefulWidget {
  const AddExpenseDialog({Key? key}) : super(key: key);

  @override
  _AddExpenseDialogState createState() => _AddExpenseDialogState();
}

class _AddExpenseDialogState extends State<AddExpenseDialog> {
  bool _isExpanded = false;

  DateTime _selectedDate = DateTime.now();
  TimeOfDay _selectedTime = TimeOfDay.now();

  String? _selectedCategory;
  String? _selectedPaymentMethod;

  String? _selectedSplitCount;

  List<String> _tags = []; // List to store selected tags

  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();

  final TextEditingController _splitController = TextEditingController();

  void _toggleExpand() {
    setState(() {
      _isExpanded = !_isExpanded;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.0),
      ),
      child: Container(
        width: MediaQuery.of(context).size.width * 0.8, // Adjust the width
        padding: EdgeInsets.all(16.0), // Adjust the padding
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              buildDialogHeader(),
              SizedBox(height: 10),
              DateTimeSelector(
                initialDate: _selectedDate,
                initialTime: _selectedTime,
                onDateTimeChanged: _onDateTimeChanged,
              ),
              SizedBox(height: 10),
              CustomDropDown(
                labelText: 'Category',
                items: ['Food', 'Transport', 'Groceries'],
                onChanged: _handleCategoryDropDownChange,
                icon: Icon(Icons.category),
              ),
              SizedBox(height: 10),
              TagChips(
                tags: _tags,
                onTagDeleted: _handleTagDeleted,
              ),
              SizedBox(height: 10),
              CustomDropDown(
                labelText: 'Payment Method',
                items: ['Cash', 'Card', 'Bank Transfer'],
                onChanged: _handlePaymentMethodDropDownChange,
                icon: Icon(Icons.payment),
              ),
              SizedBox(height: 10),
              CustomTextField(
                labelText: 'Description of Expense?',
                prefixIcon: Icon(Icons.description),
                controller: _descriptionController,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.done,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a description';
                  }
                  return null;
                },
              ),
              SizedBox(height: 10),
              CustomTextField(
                labelText: 'Amount',
                prefixIcon: Icon(Icons.attach_money),
                keyboardType: TextInputType.number,
                controller: _amountController,
                textInputAction: TextInputAction.done,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter an amount';
                  }
                  return null;
                },
              ),
              SizedBox(height: 10),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomTextField(
                    labelText: "Split Into",
                    keyboardType: TextInputType.number,
                    prefixIcon: Icon(Icons.splitscreen),
                    width: 140,
                    controller: _splitController,
                    textInputAction: TextInputAction.done,
                    initialValue: "1",
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter split count';
                      }
                      return null;
                    },
                  ),
                  CustomDropDown(
                    labelText: "Repeat",
                    items: ["No", "Monthly", "Yearly"],
                    onChanged: _handleRecurringDropDownChange,
                    width: 140,
                    icon: Icon(Icons.repeat),
                    initialValue: "No",
                  ),
                ],
              ),
              if (_isExpanded)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {},
                            child: Text('Split Into'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.grey,
                              textStyle: TextStyle(color: Colors.white), // Background color
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        DropdownButtonFormField<String>(
                          decoration: InputDecoration(
                            labelText: 'No',
                          ),
                          items: ['Yes', 'No']
                              .map((String choice) {
                            return DropdownMenuItem<String>(
                              value: choice,
                              child: Text(choice),
                            );
                          }).toList(),
                          onChanged: (value) {},
                        ),
                      ],
                    ),
                  ],
                ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: Text('SAVE EXPENSE'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal, // Background color
                  textStyle: TextStyle(color: Colors.white), // Text color
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _onDateTimeChanged(DateTime date, TimeOfDay time) {
    setState(() {
      _selectedDate = date;
      _selectedTime = time;
    });
  }

  void _handleCategoryDropDownChange(String? newValue) {
    setState(() {
      if (newValue != null && !_tags.contains(newValue)) {
        _selectedCategory = newValue;
        _tags.add(newValue);
      }
    });
  }

  void _handlePaymentMethodDropDownChange(String? newValue) {
    if (newValue != null) {
      setState(() {
        _selectedPaymentMethod = newValue;
      });
    }
  }

  void _handleRecurringDropDownChange(String? newValue) {
    setState(() {
      _selectedSplitCount = newValue;
    });
  }

  void _handleTagDeleted(String tag) {
    setState(() {
      _tags.remove(tag); // Remove tag on delete
    });
  }

  Widget buildDialogHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text('ADD EXPENSE', style: TextStyle(fontSize: 20, color: Colors.grey)),
        GestureDetector(
          onTap: _toggleExpand,
          child: Text(
            _isExpanded ? 'SHOW LESS' : 'SHOW MORE',
            style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ),
      ],
    );
  }
}
