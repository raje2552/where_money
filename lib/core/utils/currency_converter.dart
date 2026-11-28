class CurrencyConverter {
  // Exchange rates relative to base currency SAR = 1.0
  static const Map<String, double> ratesToSar = {
    'SAR': 1.0,
    'USD': 3.75, // 1 USD = 3.75 SAR
    'EUR': 4.08, // 1 EUR = 4.08 SAR
    'AED': 1.02, // 1 AED = 1.02 SAR
  };

  static const Map<String, String> symbols = {
    'SAR': 'ر.س',
    'USD': '\$',
    'EUR': '€',
    'AED': 'د.إ',
  };

  static const Map<String, String> names = {
    'SAR': 'الريال السعودي',
    'USD': 'الدولار الأمريكي',
    'EUR': 'اليورو الأوروبي',
    'AED': 'الدرهم الإماراتي',
  };

  /// Converts [amount] from [fromCurrency] to [toCurrency].
  static double convert(double amount, String fromCurrency, String toCurrency) {
    if (fromCurrency == toCurrency) return amount;

    final fromRate = ratesToSar[fromCurrency] ?? 1.0;
    final toRate = ratesToSar[toCurrency] ?? 1.0;

    // Convert from source currency to base SAR
    final amountInSar = amount * fromRate;

    // Convert base SAR to target currency
    final convertedAmount = amountInSar / toRate;

    return double.parse(convertedAmount.toStringAsFixed(2));
  }
}
