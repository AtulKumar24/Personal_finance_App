import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Models/billmodel.dart';
import '../Models/expense.dart';
import '../Services/storage_services.dart';

class HomeViewModel extends GetxController {
  final StorageService _storage = Get.find<StorageService>();

  // Controllers
  final expenseNameController = TextEditingController();
  final expenseAmountController = TextEditingController();
  final billNameController = TextEditingController();
  final billAmountController = TextEditingController();
  final billDateController = TextEditingController();
  final balanceController = TextEditingController();

  // Observables
  final totalBalance = 0.0.obs;
  final expenses = <ExpenseModel>[].obs;
  final bills = <BillModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  void loadData() {
    totalBalance.value = _storage.getDouble('balance');

    List<Map<String, dynamic>> expenseData = _storage.getList('expenses');
    expenses.value = expenseData.map((e) => ExpenseModel.fromJson(e)).toList();

    List<Map<String, dynamic>> billData = _storage.getList('bills');
    bills.value = billData.map((e) => BillModel.fromJson(e)).toList();
  }

  void saveData() {
    _storage.saveDouble('balance', totalBalance.value);
    _storage.saveList('expenses', expenses.map((e) => e.toJson()).toList());
    _storage.saveList('bills', bills.map((e) => e.toJson()).toList());
  }

  void updateBalance() {
    double newBalance = double.tryParse(balanceController.text) ?? 0;
    totalBalance.value = newBalance;
    saveData();
    balanceController.clear();
    Get.back();
    Get.snackbar('Success', 'Balance updated!');
  }

  void addExpense() {
    String name = expenseNameController.text.trim();
    double amount = double.tryParse(expenseAmountController.text) ?? 0;

    if (name.isNotEmpty && amount > 0) {
      ExpenseModel expense = ExpenseModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        amount: amount,
        date: DateTime.now(),
      );

      expenses.add(expense);
      totalBalance.value -= amount;
      saveData();

      expenseNameController.clear();
      expenseAmountController.clear();
      Get.back();
      Get.snackbar('Success', 'Expense added!');
    }
  }

  void addBill() {
    String name = billNameController.text.trim();
    double amount = double.tryParse(billAmountController.text) ?? 0;
    String dateStr = billDateController.text.trim();

    if (name.isNotEmpty && amount > 0 && dateStr.isNotEmpty) {
      BillModel bill = BillModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        amount: amount,
        dueDate: DateTime.tryParse(dateStr) ?? DateTime.now(),
      );

      bills.add(bill);
      saveData();

      billNameController.clear();
      billAmountController.clear();
      billDateController.clear();
      Get.back();
      Get.snackbar('Success', 'Bill added!');
    }
  }

  void removeExpense(String id) {
    ExpenseModel expense = expenses.firstWhere((e) => e.id == id);
    expenses.removeWhere((e) => e.id == id);
    totalBalance.value += expense.amount;
    saveData();
    Get.snackbar('Success', 'Expense removed!');
  }

  void removeBill(String id) {
    bills.removeWhere((b) => b.id == id);
    saveData();
    Get.snackbar('Success', 'Bill removed!');
  }

  @override
  void onClose() {
    expenseNameController.dispose();
    expenseAmountController.dispose();
    billNameController.dispose();
    billAmountController.dispose();
    billDateController.dispose();
    balanceController.dispose();
    super.onClose();
  }
}