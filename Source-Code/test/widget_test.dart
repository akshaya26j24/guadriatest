import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:guardia/app.dart';
import 'package:guardia/screens/login_screen.dart';
import 'package:guardia/screens/register_screen.dart';
import 'package:guardia/screens/search_screen.dart';
import 'package:guardia/services/auth_service.dart';
import 'package:guardia/utils/risk_analyzer.dart';

void main() {
  testWidgets('Guardia app shell renders 5-tab bottom navigation', (tester) async {
    await tester.pumpWidget(const GuardiaApp());

    expect(find.text('GUARDIA'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Learn'), findsOneWidget);
    expect(find.text('Assessment'), findsOneWidget);
    expect(find.text('Checklist'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);

    await tester.tap(find.text('Learn'));
    await tester.pumpAndSettle();
    expect(find.text('Safety Awareness'), findsOneWidget);
  });

  testWidgets('LoginScreen renders fields and validates empty submit', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));

    expect(find.text('Sign in to GUARDIA'), findsOneWidget);
    expect(find.text('Forgot password?'), findsOneWidget);
    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();
    expect(find.text('Email is required'), findsOneWidget);
  });

  testWidgets('RegisterScreen renders all required fields', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: RegisterScreen()));

    expect(find.text('Join GUARDIA'), findsOneWidget);
    expect(find.text('Full name'), findsOneWidget);
    expect(find.text('Confirm password'), findsOneWidget);
  });

  testWidgets('SearchScreen filters safety items', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: SearchScreen()));

    await tester.enterText(find.byType(TextField), 'Phishing');
    await tester.pumpAndSettle();
    expect(find.text('Phishing'), findsOneWidget);
  });

  group('AuthService validation', () {
    test('validates name, email and password rules', () {
      expect(AuthService.validateName('A'), isNotNull);
      expect(AuthService.validateName('Akshaya'), isNull);
      expect(AuthService.validateEmail('bad-email'), isNotNull);
      expect(AuthService.validateEmail('user@example.com'), isNull);
      expect(AuthService.validatePassword('123'), isNotNull);
      expect(AuthService.validatePassword('StrongPass!1'), isNull);
    });
  });

  group('RiskAnalyzer', () {
    test('identifies missing actions and adds assessment review when score < 60%', () {
      final risks = RiskAnalyzer.combine(
        checkedIds: {'pw_unique', 'pw_long'},
        assessmentScore: 2,
        assessmentTotal: 5,
      );
      expect(risks.any((r) => r.id == 'assessment_review'), isTrue);
      expect(risks.any((r) => r.id == 'pw_unique'), isFalse);
      expect(risks.any((r) => r.id == 'ac_2fa'), isTrue);
    });
  });
}
