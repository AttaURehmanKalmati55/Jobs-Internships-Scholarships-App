import 'package:flutter_test/flutter_test.dart';
import 'package:jobs_internships_scholarships_app/main.dart';

void main() {
  testWidgets('App starts and shows login screen', (WidgetTester tester) async {
    await tester.pumpWidget(const JobsInternshipsScholarshipsApp());
    expect(find.text('Login'), findsOneWidget);
  });
}

