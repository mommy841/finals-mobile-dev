import 'package:flutter_test/flutter_test.dart';

import 'package:my_first_app/main.dart';
import 'package:my_first_app/utils/formatters.dart';

void main() {
  testWidgets('App starts on the Get Started screen', (tester) async {
    await tester.pumpWidget(const CafebaraApp());

    expect(find.text('Cafebara'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
  });

  test('peso() formats amounts with thousands separators', () {
    expect(peso(500), '₱500');
    expect(peso(3500), '₱3,500');
    expect(peso(-200), '₱-200');
  });
}
