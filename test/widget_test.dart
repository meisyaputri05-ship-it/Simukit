
import 'package:flutter_test/flutter_test.dart';
import 'package:simukit/screens/main.dart';

void main() {
  testWidgets('SimuKit smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const SimuKitApp());
    await tester.pumpAndSettle();

    expect(find.text('SimuKit'), findsOneWidget);
    expect(find.text('Guru'), findsOneWidget);
    expect(find.text('Siswa'), findsOneWidget);
  });
}
