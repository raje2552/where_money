import 'package:equatable/equatable.dart';

class TransactionItem extends Equatable {
  final String id;
  final String transactionNo;
  final String title;
  final String subtitle;
  final double amount;
  final String dateStr;
  final String timeStr;
  final String category;
  final String badgeText;
  final bool isPositive;
  final String? remainingText;
  final String customerName;
  final String customerPhone;
  final String previousPurchases;
  final String accountBalance;
  final String paymentMethod;
  final String cardRef;
  final String bankAccount;
  final String estimatedProfit;
  final double subtotal;
  final double vat;
  final List<Map<String, dynamic>> itemsList;

  const TransactionItem({
    required this.id,
    required this.transactionNo,
    required this.title,
    required this.subtitle,
    required this.amount,
    this.dateStr = 'اليوم — 25 فبراير 2025',
    required this.timeStr,
    required this.category,
    required this.badgeText,
    required this.isPositive,
    this.remainingText,
    required this.customerName,
    required this.customerPhone,
    required this.previousPurchases,
    required this.accountBalance,
    required this.paymentMethod,
    required this.cardRef,
    required this.bankAccount,
    required this.estimatedProfit,
    required this.subtotal,
    required this.vat,
    required this.itemsList,
  });

  @override
  List<Object?> get props => [
        id,
        transactionNo,
        title,
        subtitle,
        amount,
        dateStr,
        timeStr,
        category,
        badgeText,
        isPositive,
        remainingText,
        customerName,
        customerPhone,
        previousPurchases,
        accountBalance,
        paymentMethod,
        cardRef,
        bankAccount,
        estimatedProfit,
        subtotal,
        vat,
        itemsList,
      ];
}
