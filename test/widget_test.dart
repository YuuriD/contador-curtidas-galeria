import 'package:flutter_test/flutter_test.dart';

import 'package:trabalho1/main.dart';

void main() {
  testWidgets('contador de curtidas incrementa', (WidgetTester tester) async {
    await tester.pumpWidget(const AppCurtidas());

    expect(find.text('0'), findsWidgets);
    expect(find.text('1'), findsNothing);

    await tester.ensureVisible(find.text('Curtir'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Curtir'));
    await tester.pumpAndSettle();

    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsWidgets);
  });
}
