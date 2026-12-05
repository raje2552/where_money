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
  var selectedFilterTab = 0.obs; // 0: الكل, 1: عليهم مستحقات, 2: سديدون, 3: كبار العملاء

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
    final result = await addCustomerUseCase(newCustomer);
    result.fold(
      (failure) => Get.snackbar('خطأ', failure.message),
      (_) {
        loadCustomers();
        Get.snackbar('نجاح', 'تمت إضافة العميل بنجاح');
      },
    );
  }
}
