import 'package:flutter_test/flutter_test.dart';
import 'package:notes_app_t3lm/app/app.dart';


void main() {
  testWidgets('Notes app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const NotesApp());

    // Verify that the app title is present.
    expect(find.text('My Notes'), findsOneWidget);
  });
}
