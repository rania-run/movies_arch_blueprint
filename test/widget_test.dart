import 'package:flutter_test/flutter_test.dart';
import 'package:movies_arch_blueprint/app.dart';

void main() {
  testWidgets('App renders without error', (WidgetTester tester) async {
    await tester.pumpWidget(const App());
    expect(find.text('Movies Blueprint'), findsWidgets);
  });
}
