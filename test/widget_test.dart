import 'package:flutter_test/flutter_test.dart';
import 'package:truth_or_dare/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const TruthOrDareApp());
    expect(find.text('Cảnh báo'), findsOneWidget);
  });
}
