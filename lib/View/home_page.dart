import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../View-Model/homeviewmodel.dart';

class HomeView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final homeViewModel = Get.put(HomeViewModel());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Personal Finance', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xff202A38),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Balance Section
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Total Balance', style: TextStyle(color: Colors.white70)),
                    Obx(() => Text(
                      '\$${homeViewModel.totalBalance.value.toStringAsFixed(2)}',
                      style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
                    )),
                  ],
                ),
                const Spacer(),
                IconButton(
                  onPressed: () => _showBalanceDialog(homeViewModel),
                  icon: const Icon(Icons.edit, color: Colors.white70),
                ),
              ],
            ),
            const SizedBox(height: 30),

            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _showAddExpenseDialog(homeViewModel),
                    icon: const Icon(Icons.add),
                    label: const Text('Add Expense'),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _showAddBillDialog(homeViewModel),
                    icon: const Icon(Icons.receipt),
                    label: const Text('Add Bill'),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),

            // Recent Expenses
            const Text('Recent Expenses', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
            const SizedBox(height: 10),
            Expanded(
              child: Obx(() => homeViewModel.expenses.isEmpty
                  ? const Center(child: Text('No expenses yet', style: TextStyle(color: Colors.white70)))
                  : ListView.builder(
                itemCount: homeViewModel.expenses.length,
                itemBuilder: (context, index) {
                  final expense = homeViewModel.expenses[index];
                  return Card(
                    color: const Color(0xff202A38),
                    child: ListTile(
                      leading: const Icon(Icons.remove, color: Colors.red),
                      title: Text(expense.name, style: const TextStyle(color: Colors.white)),
                      subtitle: Text(
                        DateFormat('MMM dd, yyyy').format(expense.date),
                        style: const TextStyle(color: Colors.white70),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('-\$${expense.amount.toStringAsFixed(2)}',
                              style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.white70),
                            onPressed: () => homeViewModel.removeExpense(expense.id),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              )),
            ),
          ],
        ),
      ),
    );
  }

  void _showBalanceDialog(HomeViewModel viewModel) {
    Get.dialog(
      AlertDialog(
        backgroundColor: const Color(0xff202A38),
        title: const Text('Update Balance', style: TextStyle(color: Colors.white)),
        content: TextField(
          controller: viewModel.balanceController,
          keyboardType: TextInputType.number,
          style: const TextStyle(color: Colors.white),
          decoration: const InputDecoration(
            labelText: 'New Balance',
            labelStyle: TextStyle(color: Colors.white70),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
          ElevatedButton(onPressed: viewModel.updateBalance, child: const Text('Save')),
        ],
      ),
    );
  }

  void _showAddExpenseDialog(HomeViewModel viewModel) {
    Get.dialog(
      AlertDialog(
        backgroundColor: const Color(0xff202A38),
        title: const Text('Add Expense', style: TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: viewModel.expenseNameController,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: 'Expense Name',
                labelStyle: TextStyle(color: Colors.white70),
              ),
            ),
            TextField(
              controller: viewModel.expenseAmountController,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: 'Amount',
                labelStyle: TextStyle(color: Colors.white70),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
          ElevatedButton(onPressed: viewModel.addExpense, child: const Text('Save')),
        ],
      ),
    );
  }

  void _showAddBillDialog(HomeViewModel viewModel) {
    Get.dialog(
      AlertDialog(
        backgroundColor: const Color(0xff202A38),
        title: const Text('Add Bill', style: TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: viewModel.billNameController,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: 'Bill Name',
                labelStyle: TextStyle(color: Colors.white70),
              ),
            ),
            TextField(
              controller: viewModel.billAmountController,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: 'Amount',
                labelStyle: TextStyle(color: Colors.white70),
              ),
            ),
            TextField(
              controller: viewModel.billDateController,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: 'Due Date (YYYY-MM-DD)',
                labelStyle: TextStyle(color: Colors.white70),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
          ElevatedButton(onPressed: viewModel.addBill, child: const Text('Save')),
        ],
      ),
    );
  }
}