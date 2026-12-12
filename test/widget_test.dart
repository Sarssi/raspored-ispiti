import 'package:flutter_test/flutter_test.dart';

import 'package:raspored_ispiti/main.dart';

void main() {
  testWidgets('App shows exam schedule', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Распоред за испити - 221168'), findsOneWidget);
    expect(find.text('Вкупно испити: 12'), findsOneWidget);
    expect(find.byType(MyApp), findsOneWidget);
  });
}
