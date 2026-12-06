import 'package:get/get.dart';
import '../../../../core/usecase/usecase.dart';
import '../../domain/entities/customer.dart';
import '../../domain/usecases/add_customer.dart';
import '../../domain/usecases/get_customers.dart';

class CustomersController extends GetxController {
  final GetCustomers getCustomersUseCase;
  final AddCustomer addCustomerUseCase;

  CustomersController({
    required this.getCustomersUseCase,
    required this.addCustomerUseCase,
  });

  var isLoading = false.obs;
  var customers = <Customer>[].obs;
  var filteredCustomers = <Customer>[].obs;
  
  var searchQuery = ''.obs;
  var selectedFilterTab = 0.obs; // 0: الكل, 1: العملاء, 2: الموردين, 3: المستوردين

  @override
  void onInit() {
    super.onInit();
    loadCustomers();
  }

  void loadCustomers() async {
    isLoading.value = true;
    final result = await getCustomersUseCase(const NoParams());
    result.fold(
      (failure) => Get.snackbar('خطأ', failure.message),
      (data) {
        customers.assignAll(data);
        filterCustomers();
      },
    );
    isLoading.value = false;
  }

  void changeFilterTab(int index) {
    selectedFilterTab.value = index;
    filterCustomers();
  }

  void updateSearchQuery(String query) {
    searchQuery.value = query;
    filterCustomers();
  }

  void filterCustomers() {
    var list = customers.toList();

    // Filter by contactType tab
    if (selectedFilterTab.value == 1) {
      list = list.where((c) => c.contactType == 'customer').toList();
    } else if (selectedFilterTab.value == 2) {
      list = list.where((c) => c.contactType == 'supplier').toList();
    } else if (selectedFilterTab.value == 3) {
      list = list.where((c) => c.contactType == 'importer').toList();
    }

    // Search query filter
    if (searchQuery.value.trim().isNotEmpty) {
      final q = searchQuery.value.trim().toLowerCase();
      list = list.where((c) =>
          c.name.toLowerCase().contains(q) ||
          c.phone.contains(q)).toList();
    }

    filteredCustomers.assignAll(list);
  }

  void addNewCustomer(Customer newCustomer) async {
    customers.insert(0, newCustomer);
    filterCustomers();
    final result = await addCustomerUseCase(newCustomer);
    result.fold(
      (failure) => Get.snackbar('خطأ', failure.message),
      (_) {
        loadCustomers();
      },
    );
  }

  void deleteCustomer(String customerId) {
    customers.removeWhere((c) => c.id == customerId);
    filterCustomers();
    Get.snackbar('حذف جهة اتصال', 'تمت عملية الحذف بنجاح');
  }
}
