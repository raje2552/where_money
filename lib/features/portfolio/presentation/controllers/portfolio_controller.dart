import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/services/preferences_service.dart';
import '../../../../core/usecase/usecase.dart';
import '../../../../core/utils/currency_converter.dart';
import '../../domain/entities/business_entity.dart';
import '../../domain/entities/portfolio_summary.dart';
import '../../domain/usecases/add_business_entity.dart';
import '../../domain/usecases/delete_business_entity.dart';
import '../../domain/usecases/get_business_entities.dart';
import '../../domain/usecases/get_portfolio_overview.dart';

class PortfolioController extends GetxController {
  final GetPortfolioOverview getPortfolioOverview;
  final GetBusinessEntities getBusinessEntities;
  final AddBusinessEntity addBusinessEntityUseCase;
  final DeleteBusinessEntity deleteBusinessEntityUseCase;

  PortfolioController({
    required this.getPortfolioOverview,
    required this.getBusinessEntities,
    required this.addBusinessEntityUseCase,
    required this.deleteBusinessEntityUseCase,
  });

  var isLoading = false.obs;
  var isSubmitting = false.obs;
  var errorMessage = ''.obs;
  
  Rxn<PortfolioSummary> portfolioSummary = Rxn<PortfolioSummary>();
  var businessEntities = <BusinessEntity>[].obs;
  var selectedPeriod = 'هذا الشهر'.obs;
  var activeCurrencyCode = 'SAR'.obs;
  var activeCurrencySymbol = 'ر.س'.obs;

  @override
  void onInit() {
    super.onInit();
    fetchPortfolioData();
  }

  void fetchPortfolioData() async {
    isLoading.value = true;
    errorMessage.value = '';

    final prefs = Get.find<SharedPreferences>();
    final storageCurrency = prefs.getString(PreferencesService.keyCurrencyCode) ?? 'SAR';
    activeCurrencyCode.value = storageCurrency;
    activeCurrencySymbol.value = CurrencyConverter.symbols[storageCurrency] ?? 'ر.س';

    final summaryResult = await getPortfolioOverview(const NoParams());
    final entitiesResult = await getBusinessEntities(const NoParams());

    summaryResult.fold(
      (failure) => errorMessage.value = failure.message,
      (summary) {
        if (storageCurrency == 'SAR') {
          portfolioSummary.value = summary;
        } else {
          portfolioSummary.value = PortfolioSummary(
            portfolioName: summary.portfolioName,
            ownerName: summary.ownerName,
            subtitle: summary.subtitle,
            totalRevenue: CurrencyConverter.convert(summary.totalRevenue, 'SAR', storageCurrency),
            revenueGrowthPercentage: summary.revenueGrowthPercentage,
            distributableProfit: CurrencyConverter.convert(summary.distributableProfit, 'SAR', storageCurrency),
            profitMarginPercentage: summary.profitMarginPercentage,
            availableLiquidity: CurrencyConverter.convert(summary.availableLiquidity, 'SAR', storageCurrency),
            bankAccountsCount: summary.bankAccountsCount,
          );
        }
      },
    );

    entitiesResult.fold(
      (failure) => errorMessage.value = failure.message,
      (entities) {
        if (storageCurrency == 'SAR') {
          businessEntities.assignAll(entities);
        } else {
          final convertedEntities = entities.map((e) {
            return BusinessEntity(
              id: e.id,
              name: e.name,
              commercialRegister: e.commercialRegister,
              location: e.location,
              monthlyRevenue: CurrencyConverter.convert(e.monthlyRevenue, 'SAR', storageCurrency),
              revenueGrowth: e.revenueGrowth,
              netProfit: CurrencyConverter.convert(e.netProfit, 'SAR', storageCurrency),
              profitMargin: e.profitMargin,
              bankLiquidity: CurrencyConverter.convert(e.bankLiquidity, 'SAR', storageCurrency),
              bankName: e.bankName,
              statusText: e.statusText,
              isOnlineConnected: e.isOnlineConnected,
              notices: e.notices,
              actionText: e.actionText,
              diversificationPercentage: e.diversificationPercentage,
            );
          }).toList();
          businessEntities.assignAll(convertedEntities);
        }
      },
    );

    isLoading.value = false;
  }

  void changePeriod(String period) {
    selectedPeriod.value = period;
  }

  Future<bool> addNewEntity({
    required String name,
    required String commercialRegister,
    required String location,
    required double initialCapital,
    required String entityType,
    required String sector,
  }) async {
    isSubmitting.value = true;
    
    final storageCurrency = activeCurrencyCode.value;
    final capitalInSar = CurrencyConverter.convert(initialCapital, storageCurrency, 'SAR');

    final newEntity = BusinessEntity(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      commercialRegister: commercialRegister.isEmpty ? '1010784920' : commercialRegister,
      location: location,
      monthlyRevenue: capitalInSar * 0.4,
      revenueGrowth: 12.5,
      netProfit: capitalInSar * 0.15,
      profitMargin: 22.0,
      bankLiquidity: capitalInSar,
      bankName: 'بنك المنشأة الرئيسي',
      statusText: 'نشط ومستقل',
      isOnlineConnected: true,
      notices: ['دفتر افتتاح منشأة جديدة', 'إقرار تأسيس متوازن'],
      actionText: 'الدخول إلى دفاتر المنشأة',
      diversificationPercentage: 15.0,
    );

    final result = await addBusinessEntityUseCase(newEntity);
    isSubmitting.value = false;

    return result.fold(
      (failure) {
        Get.snackbar('خطأ', failure.message);
        return false;
      },
      (_) {
        fetchPortfolioData();
        return true;
      },
    );
  }

  void deleteEntity(String id) async {
    final result = await deleteBusinessEntityUseCase(id);
    result.fold(
      (failure) => Get.snackbar('خطأ', failure.message),
      (_) {
        fetchPortfolioData();
        Get.snackbar('حذف منشأة', 'تم حذف المنشأة وتحديث الأداء المالي للمحفظة');
      },
    );
  }
}
