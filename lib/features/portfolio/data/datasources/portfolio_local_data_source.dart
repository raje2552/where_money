import '../models/business_entity_model.dart';
import '../models/portfolio_summary_model.dart';

abstract class PortfolioLocalDataSource {
  Future<PortfolioSummaryModel> getPortfolioSummary();
  Future<List<BusinessEntityModel>> getBusinessEntities();
  Future<void> addBusinessEntity(BusinessEntityModel entity);
  Future<void> deleteBusinessEntity(String id);
}

class PortfolioLocalDataSourceImpl implements PortfolioLocalDataSource {
  final List<BusinessEntityModel> _entities = [
    const BusinessEntityModel(
      id: '1',
      name: 'شركة آفاق للمقاولات والتوريدات',
      commercialRegister: '1010884920',
      location: 'الرياض',
      monthlyRevenue: 111825.0,
      revenueGrowth: 8.5,
      netProfit: 34600.0,
      profitMargin: 31.0,
      bankLiquidity: 94300.0,
      bankName: 'مصرف الراجحي',
      statusText: 'نشط ومتصل',
      isOnlineConnected: true,
      notices: ['٨ مستخلصات معلقة', 'الإقرار الضريبي جاهز'],
      actionText: 'الدخول إلى دفاتر المقاولات',
      diversificationPercentage: 45.0,
    ),
    const BusinessEntityModel(
      id: '2',
      name: 'أسواق النور للمواد الغذائية',
      commercialRegister: '1010992314',
      location: 'فرعين - الرياض',
      monthlyRevenue: 69580.0,
      revenueGrowth: 16.4,
      netProfit: 18200.0,
      profitMargin: 26.0,
      bankLiquidity: 48600.0,
      bankName: 'بنك الإنماء',
      statusText: 'نقاط بيع متصلة',
      isOnlineConnected: true,
      notices: ['جرد المخزون تم أمس', '٤ صناديق محاسبة نشطة'],
      actionText: 'الدخول إلى دفاتر التموينات',
      diversificationPercentage: 28.0,
    ),
    const BusinessEntityModel(
      id: '3',
      name: 'مقهى ومخبز إكسير النخبة',
      commercialRegister: '1010776150',
      location: 'فرع الصحافة',
      monthlyRevenue: 44730.0,
      revenueGrowth: 9.1,
      netProfit: 11400.0,
      profitMargin: 25.0,
      bankLiquidity: 27100.0,
      bankName: 'البنك الأهلي',
      statusText: 'متصل',
      isOnlineConnected: true,
      notices: ['٣ فواتير موردين مستحقة'],
      actionText: 'الدخول إلى دفاتر المقهى',
      diversificationPercentage: 18.0,
    ),
    const BusinessEntityModel(
      id: '4',
      name: 'متجر زوايا للأثاث والديكور',
      commercialRegister: '1010654321',
      location: 'منصة سلة وزد',
      monthlyRevenue: 22365.0,
      revenueGrowth: 21.0,
      netProfit: 4200.0,
      profitMargin: 19.0,
      bankLiquidity: 15200.0,
      bankName: 'بنك البلاد',
      statusText: 'سلة كلاود متصلة',
      isOnlineConnected: true,
      notices: ['٤١ شحنة قيد التوصيل'],
      actionText: 'الدخول إلى دفاتر المتجر الإلكتروني',
      diversificationPercentage: 9.0,
    ),
  ];

  @override
  Future<PortfolioSummaryModel> getPortfolioSummary() async {
    double totalRev = _entities.fold(0.0, (sum, e) => sum + e.monthlyRevenue);
    double totalProfit = _entities.fold(0.0, (sum, e) => sum + e.netProfit);
    double totalLiq = _entities.fold(0.0, (sum, e) => sum + e.bankLiquidity);

    return PortfolioSummaryModel(
      portfolioName: 'محفظة طارق المنصور ',
      ownerName: 'طارق المنصور',
      subtitle: '${_entities.length} كيانات تجارية مستقلة نشطة تحت إدارة موحدة',
      totalRevenue: totalRev,
      revenueGrowthPercentage: 14.2,
      distributableProfit: totalProfit,
      profitMarginPercentage: totalRev > 0 ? (totalProfit / totalRev * 100).toPrecision(1) : 27.5,
      availableLiquidity: totalLiq,
      bankAccountsCount: _entities.isNotEmpty ? _entities.length + 2 : 0,
    );
  }

  @override
  Future<List<BusinessEntityModel>> getBusinessEntities() async {
    return List.from(_entities);
  }

  @override
  Future<void> addBusinessEntity(BusinessEntityModel entity) async {
    _entities.insert(0, entity);
  }

  @override
  Future<void> deleteBusinessEntity(String id) async {
    _entities.removeWhere((e) => e.id == id);
  }
}

extension DoublePrecision on double {
  double toPrecision(int n) => double.parse(toStringAsFixed(n));
}
