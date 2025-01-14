import 'package:finance_tracker_frontend/Widget/Dashboard/ExpensePieChart.dart';
import 'package:finance_tracker_frontend/Widget/Dashboard/LastThreeExpenses.dart';
import 'package:finance_tracker_frontend/models/expense.dart';
import 'package:flutter/material.dart';
import 'package:finance_tracker_frontend/Widget/AddExpenseDialog.dart';
import 'package:finance_tracker_frontend/Widget/Dashboard/ExpensesBarChart.dart';
import 'package:google_fonts/google_fonts.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool _isExpanded = false;

  final List<Expense> sampleExpenses = [
    Expense(
      category: 'Lunch',
      date: DateTime(2024, 2, 12),
      amount: 41,
      imageUrl: 'assets/images/expenseImage.png',
    ),
    Expense(
      category: 'Lunch',
      date: DateTime(2024, 2, 12),
      amount: 41,
      imageUrl: 'assets/images/expenseImage.png',
    ),
    Expense(
      category: 'Lunch',
      date: DateTime(2024, 2, 12),
      amount: 41,
      imageUrl: 'assets/images/expenseImage.png',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: _buildExpandableFab(),
      backgroundColor: Colors.grey.shade200,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CircleAvatar(
              backgroundImage: AssetImage('assets/images/Profile.png'),
            ),
          ),
        ],
        title: Text(
          'Hi Sahil,',
          style: GoogleFonts.aBeeZee(
            color: Colors.black,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 6.0),
                  child: Text(
                    "Last 7 Days",
                    style: GoogleFonts.lato(
                        fontSize: 16,
                        color: Colors.grey.shade700,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 10.0,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  height: 200, // Ensure the height is consistent with the BarChart widget
                  width: MediaQuery.of(context).size.width - 20,
                  padding: EdgeInsets.fromLTRB(0, 20, 20, 10),
                  margin: EdgeInsets.symmetric(vertical: 8),
                  child: ExpensesBarChart(
                    weeklyExpenses: [10, 10, 12, 20, 30, 1, 6],
                  ),
                ),
                SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.only(left: 6.0),
                  child: Text(
                    "Monthly Split",
                    style: GoogleFonts.lato(
                        fontSize: 16,
                        color: Colors.grey.shade700,
                        fontWeight: FontWeight.bold),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 10.0,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  height: 300, // Ensure the height is consistent with the BarChart widget
                  width: MediaQuery.of(context).size.width - 20,
                  padding: EdgeInsets.fromLTRB(0, 20, 20, 10),
                  margin: EdgeInsets.symmetric(vertical: 8),
                  child: ExpensesPieChart(
                    categoryExpenses: {
                      'Food': 100,
                      'Healthcare': 50,
                      'Learning': 70,
                      'House rental': 80,
                    },
                  ),
                ),
                SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'LAST 3 EXPENSES',
                        style: GoogleFonts.lato(
                            fontSize: 16,
                            color: Colors.grey.shade700,
                            fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'View all',
                        style: TextStyle(
                          color: Colors.blue,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 10.0,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  padding: EdgeInsets.symmetric(vertical: 8),
                  margin: EdgeInsets.symmetric(vertical: 8),
                  child: LastThreeExpenses(expenses: sampleExpenses),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showExpenseDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AddExpenseDialog();
      },
    );
  }

  Widget _buildExpandableFab() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (_isExpanded) ...[
          _buildMiniFab(Icons.photo, 'Message'),
          SizedBox(height: 16),
          _buildMiniFab(Icons.receipt, 'Call'),
          SizedBox(height: 16),
        ],
        FloatingActionButton(
          onPressed: () {
            setState(() {
              _isExpanded = !_isExpanded;
            });
          },
          child: Icon(_isExpanded ? Icons.close : Icons.add),
        ),
      ],
    );
  }

  Widget _buildMiniFab(IconData icon, String tooltip) {
    return FloatingActionButton(
      mini: true,
      onPressed: () {
        _showExpenseDialog(context);
      },
      child: Icon(icon),
      heroTag: null, // Ensure unique hero tags if you have multiple FABs
      tooltip: tooltip,
    );
  }

  void _collapse() {
    if (_isExpanded) {
      setState(() {
        _isExpanded = false;
      });
    }
  }
}
