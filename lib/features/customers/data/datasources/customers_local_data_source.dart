import 'package:get_storage/get_storage.dart';
import '../models/customer_model.dart';

abstract class CustomersLocalDataSource {
  Future<List<CustomerModel>> getCustomers();
  Future<void> addCustomer(CustomerModel customer);
  Future<void> deleteCustomer(String id);
}

class CustomersLocalDataSourceImpl implements CustomersLocalDataSource {
  final GetStorage storage;
  static const String keyCustomers = 'cached_customers_list';

  CustomersLocalDataSourceImpl({required this.storage});

  @override
  Future<List<CustomerModel>> getCustomers() async {
    final rawData = storage.read<List>(keyCustomers);
    if (rawData == null || rawData.isEmpty) {
      // Default initial mock customers
      final initialData = _getInitialMockCustomers();
      await storage.write(
        keyCustomers,
        initialData.map((e) => e.toJson()).toList(),
      );
      return initialData;
    }

    return rawData
        .map((item) => CustomerModel.fromJson(Map<String, dynamic>.from(item)))
        .toList();
  }

  @override
  Future<void> addCustomer(CustomerModel customer) async {
    final current = await getCustomers();
    current.insert(0, customer);
    await storage.write(
      keyCustomers,
      current.map((e) => e.toJson()).toList(),
    );
  }

  @override
  Future<void> deleteCustomer(String id) async {
    final current = await getCustomers();
    current.removeWhere((c) => c.id == id);
    await storage.write(
      keyCustomers,
      current.map((e) => e.toJson()).toList(),
    );
  }

  List<CustomerModel> _getInitialMockCustomers() {
    return const [
      CustomerModel(
        id: '1',
        name: 'فهد الشمري',
        phone: '+966 50 123 4567',
        email: 'fahad@alofoq.com',
        totalPurchases: 84500.00,
        avatarInitials: 'ف',
        contactType: 'customer',
      ),
      CustomerModel(
        id: '2',
        name: 'عبدالرحمن العتيبي',
        phone: '+966 55 987 6543',
        email: 'abdulrahman@taameer.sa',
        totalPurchases: 142000.00,
        avatarInitials: 'س',
        contactType: 'supplier',
      ),
      CustomerModel(
        id: '3',
        name: 'محمد القحطاني',
        phone: '+966 50 444 3322',
        email: 'm.alqahtani@alsaree.com',
        totalPurchases: 32000.00,
        avatarInitials: 'م',
        contactType: 'importer',
      ),
      CustomerModel(
        id: '4',
        name: 'خالد السبيعي',
        phone: '+966 53 111 2233',
        email: 'khalid@modernbuild.sa',
        totalPurchases: 65400.00,
        avatarInitials: 'ع',
        contactType: 'customer',
      ),
      CustomerModel(
        id: '5',
        name: 'سعود الدوسري',
        phone: '+966 56 777 8899',
        email: 'saud@expert.sa',
        totalPurchases: 18500.00,
        avatarInitials: 'م',
        contactType: 'supplier',
      ),
    ];
  }
}
