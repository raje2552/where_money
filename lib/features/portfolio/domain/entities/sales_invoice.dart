import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class SalesInvoice extends Equatable {
  final String title;
  final String party;
  final String date;
  final double amount;
  final Color statusColor;
  final String invoiceNo;

  const SalesInvoice({
    required this.title,
    required this.party,
    required this.date,
    required this.amount,
    required this.statusColor,
    required this.invoiceNo,
  });

  @override
  List<Object?> get props => [
        title,
        party,
        date,
        amount,
        statusColor,
        invoiceNo,
      ];
}
