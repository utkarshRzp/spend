import 'package:finance_tracker_frontend/Widget/ViewAllExpenses/FilterActions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:dropdown_search/dropdown_search.dart';



class ExpenseFilterDialog extends StatefulWidget {
  const ExpenseFilterDialog({super.key});

  @override
  _ExpenseFilterDialogState createState() => _ExpenseFilterDialogState();
}

class _ExpenseFilterDialogState extends State<ExpenseFilterDialog> {
  String _orderBy = 'Date';
  
  List<String> _tags = ['FOOD', 'TRANSPORT', 'GROCERIES', 'ENTERTAINMENT', 'UTILITIES', 'OTHERS'];
  List<String> _selectedTags = [];
  String? _selectedTag;


  String _dateRange = 'ALL';

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.grey.shade300,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4),
      ),
      child: Container(
        width: MediaQuery.of(context).size.width * 0.8, // Adjust the width
        padding: EdgeInsets.all(10), // Adjust the padding
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _builderHeader(),
              _buildOrderBySection(),
              SizedBox(height: 10),
              _buildSearchTag(), // Add some spacing between sections
              _buildDateRangeSection(),
              SizedBox(height: 20),
              FilterActions(
                onApply: () {
                  // Handle Apply action
                  Navigator.of(context).pop();
                },
                onCancel: () {
                  // Handle Cancel action
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _builderHeader() {
    return Container(
      padding: EdgeInsets.fromLTRB(0,5,0,18),
      child: Text(
        "FILTERS",
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 24,
          color: Colors.grey.shade800,
        ),
      ),
    );
  }

  Widget _buildOrderBySection() {
    return Container(
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10.0,
            offset: Offset(0, 4),
          ),
        ],
        borderRadius: BorderRadius.circular(12)
      
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: [
              Icon(Icons.sort, size: 28,),
              SizedBox(width: 10,),
              Text(
                'Order By',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey.shade700
                )
               ),
            ],
          ),
          _buildCustomRadioListTile('Date'),
          _buildCustomRadioListTile('Amount'),
        ],
      ),
    );
  }

  Widget _buildTagSelectorFilter() {
    return Container(
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10.0,
            offset: Offset(0, 4),
          ),
        ],
        borderRadius: BorderRadius.circular(12)
      
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          
        ],
      ),
    );
  }

  Widget _buildSearchTag() {
    return Container(
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10.0,
            offset: Offset(0, 4),
          ),
        ],
        borderRadius: BorderRadius.circular(12)
        
      ),
      margin: EdgeInsets.fromLTRB(0, 10, 0, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildDropdown(),
          SizedBox(height: 10),
          _buildSelectedTags(),
          SizedBox(height: 20,),
        ],
      ),
    );
  }

  Widget _buildDropdown() {
    return DropdownSearch<String>(
      // popupProps: PopupProps.bottomSheet(),
      items: _tags,

      dropdownDecoratorProps: DropDownDecoratorProps(
          dropdownSearchDecoration: InputDecoration(
          labelText: "Add Tags",
          
          contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
          ),

          filled: true, // Enable filling the background color
          fillColor: Colors.grey.shade200,
          
        ),
      ),
      
      onChanged: (value) {
        setState(() {
          if (value != null && !_selectedTags.contains(value)) {
            _selectedTags.add(value);
            _selectedTag = null;
          }
        });
      },

      

    );
  }

   Widget _buildSelectedTags() {
    return Wrap(
      spacing: 8.0,
      runSpacing: 4.0,
      children: _selectedTags
          .map((tag) => Chip(
                label: Text(tag),
                backgroundColor: Colors.blue.shade200,
                onDeleted: () {
                  setState(() {
                    _selectedTags.remove(tag);
                  });
                },
              ))
          .toList(),
    );
  }


  Widget _buildDateRangeSection() {
    return Container(
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10.0,
            offset: Offset(0, 4),
          ),
          
        ],
        borderRadius: BorderRadius.circular(12)
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: [
              Icon(Icons.calendar_month, size: 28,),
              SizedBox(width: 10,),
              Text('Date Range', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.grey.shade700)),
            ],
          ),
          _buildCustomRadioListTile('Today', 'TODAY'),
          _buildCustomRadioListTile('This Week', 'THIS_WEEK'),
          _buildCustomRadioListTile('This Month', 'THIS_MONTH'),
          _buildCustomRadioListTile('This Year', 'THIS_YEAR'),
          _buildCustomRadioListTile('All', 'ALL'),
        ],
      ),
    );
  }

 Widget _buildCustomRadioListTile(String title, [String? value]) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 0.0, vertical: 0.0),
      leading: Radio<String>(
        value: value ?? title.toUpperCase(),
        groupValue: value == null ? _orderBy : _dateRange,
        onChanged: (String? newValue) {
          setState(() {
            if (value == null) {
              _orderBy = newValue!;
            } else {
              _dateRange = newValue!;
            }
          });
        },
      ),
      title: Text(
        title,
        style: TextStyle(fontSize: 18),
      ),
      minLeadingWidth: 24,
      horizontalTitleGap: 0,
      dense: true,
    );
  }

  

}

