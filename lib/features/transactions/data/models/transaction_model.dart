import '../../domain/entities/transaction_item.dart';

class TransactionModel extends TransactionItem {
  const TransactionModel({
    required super.id,
    required super.transactionNo,
    required super.title,
    required super.subtitle,
    required super.amount,
    super.dateStr = 'اليوم — 25 فبراير 2025',
    required super.timeStr,
    required super.category,
    required super.badgeText,
    required super.isPositive,
    super.remainingText,
    required super.customerName,
    required super.customerPhone,
    required super.previousPurchases,
    required super.accountBalance,
    required super.paymentMethod,
    required super.cardRef,
    required super.bankAccount,
    required super.estimatedProfit,
    required super.subtotal,
    required super.vat,
    required super.itemsList,
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id'] ?? '',
      transactionNo: json['transactionNo'] ?? 'TRX-8924',
      title: json['title'] ?? '',
      subtitle: json['subtitle'] ?? '',
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      dateStr: json['dateStr'] ?? 'اليوم — 25 فبراير 2025',
      timeStr: json['timeStr'] ?? '',
      category: json['category'] ?? 'POS',
      badgeText: json['badgeText'] ?? '',
      isPositive: json['isPositive'] ?? true,
      remainingText: json['remainingText'],
      customerName: json['customerName'] ?? 'فهد الشمري',
      customerPhone: json['customerPhone'] ?? '+966 50 123 4567',
      previousPurchases: json['previousPurchases'] ?? '3,450.00 ر.س',
      accountBalance: json['accountBalance'] ?? '0.00 ر.س (مسدد بالكامل)',
      paymentMethod: json['paymentMethod'] ?? 'بطاقة مدى (POS Card)',
      cardRef: json['cardRef'] ?? 'MADA-982184-SA',
      bankAccount: json['bankAccount'] ?? 'الصندوق الرئيسي (تموينات النور)',
      estimatedProfit: json['estimatedProfit'] ?? '+140.00 ر.س (33.3%)',
      subtotal: (json['subtotal'] as num?)?.toDouble() ?? 400.00,
      vat: (json['vat'] as num?)?.toDouble() ?? 20.00,
      itemsList: json['itemsList'] != null
          ? List<Map<String, dynamic>>.from(json['itemsList'])
          : [
              {'name': 'حبوب قهوة عضوية مختصة 500g', 'qty': 2, 'unitPrice': 120.0, 'total': 240.0, 'cost': 160.0, 'profit': 80.0},
              {'name': 'صندوق حليب طازج', 'qty': 3, 'unitPrice': 60.0, 'total': 180.0, 'cost': 120.0, 'profit': 60.0},
            ],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'transactionNo': transactionNo,
      'title': title,
      'subtitle': subtitle,
      'amount': amount,
      'dateStr': dateStr,
      'timeStr': timeStr,
      'category': category,
      'badgeText': badgeText,
      'isPositive': isPositive,
      'remainingText': remainingText,
      'customerName': customerName,
      'customerPhone': customerPhone,
      'previousPurchases': previousPurchases,
      'accountBalance': accountBalance,
      'paymentMethod': paymentMethod,
      'cardRef': cardRef,
      'bankAccount': bankAccount,
      'estimatedProfit': estimatedProfit,
      'subtotal': subtotal,
      'vat': vat,
      'itemsList': itemsList,
    };
  }
}
