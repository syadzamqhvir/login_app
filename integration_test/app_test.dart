import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:login_app/main.dart' as app; // ganti sesuai nama project

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Login flow test', (WidgetTester tester) async {
    // jalankan aplikasi
    app.main();
    await tester.pumpAndSettle();

    // cek widget ada
    expect(find.byKey(const Key('emailField')), findsOneWidget);
    expect(find.byKey(const Key('passwordField')), findsOneWidget);
    expect(find.byKey(const Key('loginButton')), findsOneWidget);

    // isi form
    await tester.enterText(find.byKey(const Key('emailField')), 'test@example.com');
    await tester.enterText(find.byKey(const Key('passwordField')), '12345');

    // klik login
    await tester.tap(find.byKey(const Key('loginButton')));
    await tester.pumpAndSettle();

    // cek pindah ke halaman home
    expect(find.text('Welcome Home!'), findsOneWidget);
  });
}
