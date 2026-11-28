import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/services/preferences_service.dart';
import '../../../../core/usecase/usecase.dart';
import '../../../../core/utils/currency_converter.dart';
import '../../domain/entities/transaction_item.dart';
import '../../domain/usecases/get_transactions.dart';

class TransactionsController extends GetxController {
  final GetTransactions getTransactionsUseCase;

  TransactionsController({required this.getTransactionsUseCase});

  var isLoading = false.obs;
  var transactions = <TransactionItem>[].obs;
  var filteredTransactions = <TransactionItem>[].obs;
  
  var searchQuery = ''.obs;
  var selectedFilterTab = 0.obs; // 0: الكل, 1: مبيعات نقدية و POS, 2: سداد ديون
  var activeCurrencySymbol = 'ر.س'.obs;

  @override
  void onInit() {
    super.onInit();
    loadTransactions();
  }

  void loadTransactions() async {
    isLoading.value = true;
    final prefs = Get.find<SharedPreferences>();
    final currency = prefs.getString(PreferencesService.keyCurrencyCode) ?? 'SAR';
    activeCurrencySymbol.value = CurrencyConverter.symbols[currency] ?? 'ر.س';

    final result = await getTransactionsUseCase(const NoParams());
    result.fold(
      (failure) => Get.snackbar('Error', failure.message),
      (items) {
        if (currency == 'SAR') {
          transactions.assignAll(items);
        } else {
          final converted = items.map((item) {
            return TransactionItem(
              id: item.id,
              transactionNo: item.transactionNo,
              title: item.title,
              subtitle: item.subtitle,
              amount: CurrencyConverter.convert(item.amount, 'SAR', currency),
              dateStr: item.dateStr,
              timeStr: item.timeStr,
              category: item.category,
              badgeText: item.badgeText,
              isPositive: item.isPositive,
              remainingText: item.remainingText,
              customerName: item.customerName,
              customerPhone: item.customerPhone,
              previousPurchases: item.previousPurchases,
              accountBalance: item.accountBalance,
              paymentMethod: item.paymentMethod,
              cardRef: item.cardRef,
              bankAccount: item.bankAccount,
              estimatedProfit: item.estimatedProfit,
              subtotal: CurrencyConverter.convert(item.subtotal, 'SAR', currency),
              vat: CurrencyConverter.convert(item.vat, 'SAR', currency),
              itemsList: item.itemsList,
            );
          }).toList();
          transactions.assignAll(converted);
        }
        filterTransactions();
      },
    );
    isLoading.value = false;
  }

  void addTransactionItem(TransactionItem newItem) {
    transactions.insert(0, newItem);
    filterTransactions();
  }

  void changeFilterTab(int index) {
    selectedFilterTab.value = index;
    filterTransactions();
  }

  void updateSearchQuery(String query) {
    searchQuery.value = query;
    filterTransactions();
  }

  void filterTransactions() {
    var list = transactions.toList();

    // Tab filter
    if (selectedFilterTab.value == 1) {
      list = list.where((t) => t.category == 'POS' || t.category == 'Ecommerce').toList();
    } else if (selectedFilterTab.value == 2) {
      list = list.where((t) => t.category == 'Customer' || t.category == 'Supplier').toList();
    }

    // Search query filter
    if (searchQuery.value.trim().isNotEmpty) {
      final q = searchQuery.value.trim().toLowerCase();
      list = list.where((t) => t.title.toLowerCase().contains(q) || t.subtitle.toLowerCase().contains(q)).toList();
    }

    filteredTransactions.assignAll(list);
  }
}
