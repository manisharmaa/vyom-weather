import 'package:flutter_test/flutter_test.dart';
import 'package:viom/app.dart';

void main() {
  testWidgets('ViomApp renders initial navigation shell', (tester) async {
    await tester.pumpWidget(const ViomApp());
    await tester.pumpAndSettle();

    expect(find.text('Viom — Home'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Forecast'), findsOneWidget);
    expect(find.text('Map'), findsOneWidget);
    expect(find.text('Locations'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
  });
}
