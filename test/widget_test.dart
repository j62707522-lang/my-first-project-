import 'package:flutter_test/flutter_test.dart';
import 'package:repost_cleaner/main.dart';

void main() {
  testWidgets('Repost Cleaner dashboard test', (tester) async {
    await tester.pumpWidget(const RepostCleanerApp());

    expect(find.text('REPOST CLEANER'), findsOneWidget);
    expect(find.text('Welcome Back!'), findsOneWidget);
    expect(find.text('MANAGE REPOSTS'), findsOneWidget);
  });
}
