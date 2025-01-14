import 'package:finance_tracker_frontend/Widget/AddExpenseDialog.dart';
import 'package:finance_tracker_frontend/Widget/ExpenseFilterDialog.dart';
import 'package:flutter/material.dart';

class ExpensesScreen extends StatefulWidget {
  @override
  State<ExpensesScreen> createState() => _ExpensesScreenState();
}

class _ExpensesScreenState extends State<ExpensesScreen> {
  final List<Map<String, String>> expenses = [
    {
      'title': 'Lunch',
      'date': '12th Feb, 2024',
      'amount': '\$41',
      'image': 'assets/images/expenseImage.png'
    },
    {
      'title': 'Product name',
      'date': 'Nisi reprehenderit',
      'amount': '\$98',
      'image': 'assets/images/expenseImage.png'
    },
    {
      'title': 'Product name',
      'date': 'Laboris aliquip ei',
      'amount': '\$27',
      'image': 'assets/images/expenseImage.png'
    },
    {
      'title': 'Product name',
      'date': 'Magna culpa aut',
      'amount': '\$71',
      'image': 'assets/images/expenseImage.png'
    },
    {
      'title': 'Product name',
      'date': 'Magna laborum',
      'amount': '\$91',
      'image': 'assets/images/expenseImage.png'
    },
  ];


  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "VIEW ALL EXPENSES",
          style: TextStyle(
            color: Colors.grey,
            fontWeight: FontWeight.bold
          ),
        ),
        actions: [
          IconButton(
            onPressed: (){
              showDialog(context: context, builder: (BuildContext context) {
                return ExpenseFilterDialog();
              });
            },
            icon: Icon(
              Icons.filter_alt,
              color: Colors.blue,
              size: 30,
            )
          )
        ],
      ),
      body: ListView.builder(
        itemCount: expenses.length,
        itemBuilder: (context, index) {
          final expense = expenses[index];
          return ListTile(
            leading: CircleAvatar(
              radius: 20,
              backgroundImage: AssetImage(expense['image']!),
            ) 
            ,
            title: Text(expense['title']!),
            subtitle: Text(expense['date']!),
            trailing: Text(expense['amount']!,
              style: TextStyle(
                fontSize: 16
              ),
            ),
            onTap: () {},
          );
        },
      ),
    );
  }


  

  Widget _buildSelectedFilterTags() {
    var selectedTags = ['ALL', 'THIS MONTH', 'FOOD'];
    return Container(
      width: 150,
      child: Wrap(
        spacing: 10,
        children: selectedTags.map((tag) {
          return Chip(
            label: Text(tag, style: TextStyle(color: Colors.blue),),
            backgroundColor: Colors.blueAccent,
            
          );
        }).toList(),
      ),
    );
  }
}
