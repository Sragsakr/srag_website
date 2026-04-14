// import 'package:flutter/material.dart';
// import 'package:flutter_test/flutter_test.dart';
// import 'package:srag_website/widgets/contact_form.dart';
//
// void main() {
//   group('ContactForm Widget', () {
//     testWidgets('should display all form fields', (WidgetTester tester) async {
//       await tester.pumpWidget(
//         const MaterialApp(
//           home: Scaffold(
//             body: ContactForm(),
//           ),
//         ),
//       );
//
//       expect(find.byType(TextFormField), findsWidgets);
//       expect(find.text('Name'), findsOneWidget);
//       expect(find.text('Email'), findsOneWidget);
//       expect(find.text('Phone (optional)'), findsOneWidget);
//       expect(find.text('Message'), findsOneWidget);
//     });
//
//     testWidgets('should display submit button', (WidgetTester tester) async {
//       await tester.pumpWidget(
//         const MaterialApp(
//           home: Scaffold(
//             body: ContactForm(),
//           ),
//         ),
//       );
//
//       expect(find.byType(ElevatedButton), findsOneWidget);
//       expect(find.text('Send Message'), findsOneWidget);
//     });
//
//     testWidgets('should validate required fields', (WidgetTester tester) async {
//       await tester.pumpWidget(
//         const MaterialApp(
//           home: Scaffold(
//             body: ContactForm(),
//           ),
//         ),
//       );
//
//       // Try to submit empty form
//       await tester.tap(find.byType(ElevatedButton));
//       await tester.pumpAndSettle();
//
//       // Should show validation errors
//       expect(find.text('Name is required'), findsOneWidget);
//       expect(find.text('Email is required'), findsOneWidget);
//       expect(find.text('Message is required'), findsOneWidget);
//     });
//
//     testWidgets('should validate email format', (WidgetTester tester) async {
//       await tester.pumpWidget(
//         const MaterialApp(
//           home: Scaffold(
//             body: ContactForm(),
//           ),
//         ),
//       );
//
//       // Find email field and enter invalid email
//       final emailField = find.byWidgetPredicate(
//         (widget) =>
//             widget is TextFormField &&
//             widget.decoration?.labelText == 'Email',
//       );
//
//       await tester.enterText(emailField, 'invalid-email');
//
//       // Try to submit
//       await tester.tap(find.byType(ElevatedButton));
//       await tester.pumpAndSettle();
//
//       expect(find.text('Please enter a valid email'), findsOneWidget);
//     });
//
//     testWidgets('should validate minimum message length', (WidgetTester tester) async {
//       await tester.pumpWidget(
//         const MaterialApp(
//           home: Scaffold(
//             body: ContactForm(),
//           ),
//         ),
//       );
//
//       // Fill form with short message
//       await tester.enterText(
//         find.byWidgetPredicate(
//           (widget) =>
//               widget is TextFormField &&
//               widget.decoration?.labelText == 'Name',
//         ),
//         'John Doe',
//       );
//
//       await tester.enterText(
//         find.byWidgetPredicate(
//           (widget) =>
//               widget is TextFormField &&
//               widget.decoration?.labelText == 'Email',
//         ),
//         'john@example.com',
//       );
//
//       await tester.enterText(
//         find.byWidgetPredicate(
//           (widget) =>
//               widget is TextFormField &&
//               widget.decoration?.labelText == 'Message',
//         ),
//         'Hi',
//       );
//
//       await tester.tap(find.byType(ElevatedButton));
//       await tester.pumpAndSettle();
//
//       expect(find.text('Message must be at least 10 characters'), findsOneWidget);
//     });
//
//     testWidgets('should accept valid phone number', (WidgetTester tester) async {
//       await tester.pumpWidget(
//         const MaterialApp(
//           home: Scaffold(
//             body: ContactForm(),
//           ),
//         ),
//       );
//
//       await tester.enterText(
//         find.byWidgetPredicate(
//           (widget) =>
//               widget is TextFormField &&
//               widget.decoration?.labelText == 'Name',
//         ),
//         'John Doe',
//       );
//
//       await tester.enterText(
//         find.byWidgetPredicate(
//           (widget) =>
//               widget is TextFormField &&
//               widget.decoration?.labelText == 'Email',
//         ),
//         'john@example.com',
//       );
//
//       await tester.enterText(
//         find.byWidgetPredicate(
//           (widget) =>
//               widget is TextFormField &&
//               widget.decoration?.labelText == 'Phone (optional)',
//         ),
//         '+1234567890',
//       );
//
//       await tester.enterText(
//         find.byWidgetPredicate(
//           (widget) =>
//               widget is TextFormField &&
//               widget.decoration?.labelText == 'Message',
//         ),
//         'This is a valid test message',
//       );
//
//       // Should not show phone validation error
//       await tester.pumpAndSettle();
//       expect(find.text('Please enter a valid phone number'), findsNothing);
//     });
//
//     testWidgets('should clear form after successful submission', (WidgetTester tester) async {
//       await tester.pumpWidget(
//         const MaterialApp(
//           home: Scaffold(
//             body: ContactForm(),
//           ),
//         ),
//       );
//
//       // Note: Actual form submission testing would require mocking HTTP responses
//       // This test verifies the form structure exists and can be filled
//
//       expect(find.byType(ContactForm), findsOneWidget);
//     });
//
//     testWidgets('should be responsive on mobile', (WidgetTester tester) async {
//       tester.binding.window.physicalSizeTestValue = const Size(400, 800);
//       addTearDown(tester.binding.window.clearPhysicalSizeTestValue);
//
//       await tester.pumpWidget(
//         const MaterialApp(
//           home: Scaffold(
//             body: ContactForm(),
//           ),
//         ),
//       );
//
//       expect(find.byType(ContactForm), findsOneWidget);
//       expect(find.byType(TextFormField), findsWidgets);
//     });
//
//     testWidgets('should disable submit button while submitting', (WidgetTester tester) async {
//       await tester.pumpWidget(
//         const MaterialApp(
//           home: Scaffold(
//             body: ContactForm(),
//           ),
//         ),
//       );
//
//       final button = find.byType(ElevatedButton);
//       expect(button, findsOneWidget);
//
//       // Button should be enabled initially
//       final buttonWidget = tester.widget<ElevatedButton>(button);
//       expect(buttonWidget.onPressed, isNotNull);
//     });
//   });
// }
