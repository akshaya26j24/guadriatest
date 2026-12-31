import 'package:flutter_test/flutter_test.dart';
import 'package:guardia/app.dart';

void main() {
  testWidgets('Guardia app shell renders navigation', (tester) async {
    await tester.pumpWidget(const GuardiaApp());

    expect(find.text('GUARDIA'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Checklist'), findsOneWidget);
    expect(find.text('Follow-Up'), findsOneWidget);
    expect(find.text('Guide'), findsOneWidget);
  });
}
