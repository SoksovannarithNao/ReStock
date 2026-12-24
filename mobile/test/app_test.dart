import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:restock/main.dart';

void main() {
  testWidgets('app starts and shows its title', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: RestockApp()));
    await tester.pumpAndSettle();
    expect(find.text('ReStock'), findsOneWidget);
  });
}
