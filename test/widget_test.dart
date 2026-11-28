import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:where_money/main.dart';

void main() {
  testWidgets('WhereMoneyApp smoke test', (WidgetTester tester) async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await GetStorage.init();
    if (!Get.isRegistered<GetStorage>()) {
      Get.put<GetStorage>(GetStorage());
    }

    // Build our app and trigger a frame.
    await tester.pumpWidget(const WhereMoneyApp());

    // Verify that app starts up with title.
    expect(find.text('Where Money? 💰'), findsOneWidget);
  });
}
