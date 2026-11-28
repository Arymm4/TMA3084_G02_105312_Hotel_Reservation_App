import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_reservation_app/booking_form_page.dart';
import 'package:hotel_reservation_app/room_list_page.dart';
import 'package:hotel_reservation_app/validators.dart';

void main() {
  // Set up the booking form before each test.
  Future<void> loadBookingForm(WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: BookingFormPage()));

    await tester.pumpAndSettle();
  }

  // Find the guest name field.
  final nameField = find.widgetWithText(TextFormField, 'Guest name');

  // Find the phone number field.
  final phoneField = find.widgetWithText(TextFormField, 'Phone number');

  final reserveButton = find.widgetWithText(FilledButton, 'Reserve');

  // Scroll to the Reserve button and submit the form.
  Future<void> submitForm(WidgetTester tester) async {
    await tester.ensureVisible(reserveButton);
    await tester.pumpAndSettle();
    await tester.tap(reserveButton);
    await tester.pumpAndSettle();
  }

  // AC1: Empty booking form validation.
  testWidgets('AC1: Submitting an empty form displays all required errors', (
    WidgetTester tester,
  ) async {
    await loadBookingForm(tester);

    await submitForm(tester);

    final nameError = validateName('');
    final phoneError = validatePhone('');
    final dateError = validateCheckIn(null);
    final policyError = validateAgreement(false);

    expect(nameError, isNotNull);
    expect(phoneError, isNotNull);
    expect(dateError, isNotNull);
    expect(policyError, isNotNull);

    expect(find.text(nameError!), findsOneWidget);
    expect(find.text(phoneError!), findsOneWidget);
    expect(find.text(dateError!), findsOneWidget);
    expect(find.text(policyError!), findsOneWidget);

    expect(find.byType(RoomListPage), findsNothing);
  });

  // AC2: Invalid phone number validation.
  testWidgets('AC2: Phone number with fewer than 10 digits displays error', (
    WidgetTester tester,
  ) async {
    await loadBookingForm(tester);

    await tester.ensureVisible(phoneField);
    await tester.enterText(phoneField, '123456789');
    await tester.pumpAndSettle();

    await submitForm(tester);

    expect(find.text('Use 10 or 11 digits, numbers only'), findsOneWidget);

    expect(find.byType(RoomListPage), findsNothing);
  });

  // AC3: Invalid guest name validation.
  testWidgets('AC3: Guest name with fewer than 3 characters displays error', (
    WidgetTester tester,
  ) async {
    await loadBookingForm(tester);

    await tester.ensureVisible(nameField);
    await tester.enterText(nameField, 'Al');
    await tester.pumpAndSettle();

    await submitForm(tester);

    expect(find.text('Name must have at least 3 characters'), findsOneWidget);

    expect(find.byType(RoomListPage), findsNothing);
  });

  // AC4: Successful booking with valid details.
  testWidgets('AC4: Valid booking details open Choose Your Room screen', (
    WidgetTester tester,
  ) async {
    await loadBookingForm(tester);

    // Enter a valid guest name.
    await tester.ensureVisible(nameField);
    await tester.enterText(nameField, 'Alice Tan');
    await tester.pumpAndSettle();

    // Enter a valid phone number.
    await tester.ensureVisible(phoneField);
    await tester.enterText(phoneField, '0123456789');
    await tester.pumpAndSettle();

    // Open the check-in date picker.
    final dateButton = find.text('Choose check-in date');

    await tester.ensureVisible(dateButton);
    await tester.tap(dateButton);
    await tester.pumpAndSettle();

    expect(find.byType(DatePickerDialog), findsOneWidget);

    // Confirm the initially selected date (today).
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();

    expect(find.byType(DatePickerDialog), findsNothing);
    expect(find.text('Choose check-in date'), findsNothing);

    // Accept the hotel policy.
    final policyCheckbox = find.widgetWithText(
      CheckboxListTile,
      'I accept the hotel policy',
    );

    await tester.ensureVisible(policyCheckbox);
    await tester.tap(policyCheckbox);
    await tester.pumpAndSettle();

    expect(tester.widget<CheckboxListTile>(policyCheckbox).value, isTrue);

    // Submit the completed booking form.
    await submitForm(tester);

    // Verify successful navigation.
    expect(find.byType(RoomListPage), findsOneWidget);
    expect(find.text('Choose Your Room'), findsOneWidget);
  });

  // AC5: Name error disappears after correcting the input.
  testWidgets('AC5: Entering a valid guest name removes the name error', (
    WidgetTester tester,
  ) async {
    await loadBookingForm(tester);

    // Enter an invalid guest name.
    await tester.ensureVisible(nameField);
    await tester.enterText(nameField, 'Al');
    await tester.pumpAndSettle();

    await submitForm(tester);

    // Verify that the validation error appears.
    expect(find.text('Name must have at least 3 characters'), findsOneWidget);

    // Correct the guest name.
    await tester.ensureVisible(nameField);
    await tester.enterText(nameField, 'Alice Tan');
    await tester.pumpAndSettle();

    // Verify that the error disappears automatically.
    expect(find.text('Name must have at least 3 characters'), findsNothing);
  });
}
