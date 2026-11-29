import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class SupplierInvoice extends Equatable {
  final String title;
  final String party;
  final String date;
  final double amount;
  final String status;
  final Color statusColor;
  final String invoiceNo;

  const SupplierInvoice({
    required this.title,
    required this.party,
    required this.date,
    required this.amount,
    required this.status,
    required this.statusColor,
    required this.invoiceNo,
  });

  @override
  List<Object?> get props => [
        title,
        party,
        date,
        amount,
        status,
        statusColor,
        invoiceNo,
      ];
}
