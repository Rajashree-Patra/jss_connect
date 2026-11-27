import 'package:flutter_test/flutter_test.dart';
import 'package:jss_connect/main.dart';

void main() {
  testWidgets('JSS Connect app loads successfully', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const JSSConnectApp());

    // Verify JSS CONNECT title is present
    expect(find.text('JSS CONNECT'), findsWidgets);
  });
}
