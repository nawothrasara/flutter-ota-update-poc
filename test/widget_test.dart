import 'package:flutter_test/flutter_test.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:online_update_test/main.dart';

void main() {
  testWidgets('shows version, build number and update button', (tester) async {
    PackageInfo.setMockInitialValues(
      appName: 'online_update_test',
      packageName: 'com.example.online_update_test',
      version: '1.0.0',
      buildNumber: '1',
      buildSignature: '',
    );

    await tester.pumpWidget(const UpdatePracticeApp());
    await tester.pumpAndSettle();

    expect(find.text('Version 1.0.0'), findsOneWidget);
    expect(find.text('Build 1'), findsOneWidget);

    await tester.tap(find.text('Check for update'));
    await tester.pump();
    expect(find.text('Update server is not set up yet'), findsOneWidget);
  });
}