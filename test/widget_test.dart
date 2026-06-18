import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:onebite/main.dart';
import 'package:onebite/constants/app_strings.dart';
import 'package:onebite/screens/dashboard/dashboard_screen.dart';
import 'package:onebite/screens/restaurant/profile_creation_screen.dart';

void main() {
  testWidgets('Splash Screen smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the splash screen shows the App Name
    expect(find.text(AppStrings.appName), findsOneWidget);
    expect(find.text(AppStrings.slogan), findsOneWidget);

    // Verify that a progress indicator is present
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    // Advance the mock clock by 3 seconds to trigger transition
    await tester.pump(const Duration(seconds: 3));
    // Re-pump once more for the transition animation frame
    await tester.pumpAndSettle();

    // Verify that the Login Screen is loaded
    expect(find.text(AppStrings.loginTitle), findsOneWidget);
    expect(find.text(AppStrings.loginButton), findsOneWidget);
  });

  testWidgets('Profile Creation Screen layout test', (WidgetTester tester) async {
    // Build the ProfileCreationScreen inside a MaterialApp
    await tester.pumpWidget(
      const MaterialApp(
        home: ProfileCreationScreen(),
      ),
    );

    // Verify header title and subtitle
    expect(find.text(AppStrings.profileTitle), findsOneWidget);
    expect(find.text(AppStrings.profileSubtitle), findsOneWidget);

    // Verify input fields labels
    expect(find.text(AppStrings.restaurantNameLabel), findsOneWidget);
    expect(find.text(AppStrings.descriptionLabel), findsOneWidget);
    expect(find.text(AppStrings.addressLabel), findsOneWidget);
    expect(find.text(AppStrings.cuisineLabel), findsOneWidget);
    expect(find.text(AppStrings.openingHoursLabel), findsOneWidget);
    expect(find.text(AppStrings.uploadLogoLabel), findsOneWidget);

    // Verify the Save Button
    expect(find.text(AppStrings.saveProfileButton), findsOneWidget);
  });

  testWidgets('Dashboard Screen layout and interaction test', (WidgetTester tester) async {
    // Build the DashboardScreen inside a MaterialApp
    await tester.pumpWidget(
      const MaterialApp(
        home: DashboardScreen(),
      ),
    );

    // Verify header and dummy restaurant info are displayed
    expect(find.text(AppStrings.dashboardTitle), findsOneWidget);
    expect(find.text(AppStrings.dummyName), findsOneWidget);
    expect(find.text(AppStrings.dummyAddress), findsOneWidget);
    expect(find.text(AppStrings.dummyHours), findsOneWidget);

    // Verify cuisine tags are present
    expect(find.text(AppStrings.dummyCuisine1), findsOneWidget);
    expect(find.text(AppStrings.dummyCuisine2), findsOneWidget);
    expect(find.text(AppStrings.dummyCuisine3), findsOneWidget);

    // Verify initial status is OPEN
    expect(find.text(AppStrings.statusOpen), findsOneWidget);
    expect(find.text(AppStrings.statusClosed), findsNothing);

    // Toggle the status switch
    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();

    // Verify status changes to CLOSED
    expect(find.text(AppStrings.statusClosed), findsOneWidget);
    expect(find.text(AppStrings.statusOpen), findsNothing);

    // Verify initial approval status is PENDING
    expect(find.text(AppStrings.approvalPending), findsOneWidget);
    expect(find.text(AppStrings.approvalApproved), findsNothing);

    // Tap the approval card (which toggles isApproved state)
    await tester.tap(find.text(AppStrings.approvalPending));
    await tester.pumpAndSettle();

    // Verify status changes to APPROVED
    expect(find.text(AppStrings.approvalApproved), findsOneWidget);
    expect(find.text(AppStrings.approvalPending), findsNothing);
  });
}
