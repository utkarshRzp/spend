import 'package:finance_tracker_frontend/models/expense.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class LastThreeExpenses extends StatelessWidget {
  final List<Expense> expenses;

  const LastThreeExpenses({required this.expenses});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: expenses.length,
      
      itemBuilder: (context, index) {
        final expense = expenses[index];
        return Padding(
          padding: const EdgeInsets.only(left: 10),
          child: Card(
              color: Colors.lightBlueAccent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: ListTile(
                
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: CircleAvatar(
                    radius: 20,
                    backgroundImage: AssetImage(expense.imageUrl),
                  ) 
                  
                  // Image.network(
                  //   expense.imageUrl,
                  //   width: 50,
                  //   height: 50,
                  //   fit: BoxFit.cover,
                  // ),
                ),
                title: Text(
                  expense.category,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  DateFormat('dd MMM, yyyy').format(expense.date),
                  style: TextStyle(fontStyle: FontStyle.italic),
                ),
                trailing: Text(
                  '\$${expense.amount}',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
          ),
        );
      },
    );
  }
}
