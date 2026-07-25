// This is a basic Flutter widget test for chores_app.
// Tests that the basic setup works without rendering the full app.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  testWidgets('ProviderScope is properly set up', (WidgetTester tester) async {
    // Simple test that just verifies ProviderScope works
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(
          home: Scaffold(
            body: Center(child: Text('Test')),
          ),
        ),
      ),
    );

    // Just verify ProviderScope is in the tree
    expect(find.byType(ProviderScope), findsOneWidget);
    expect(find.text('Test'), findsOneWidget);
  });

  testWidgets('Riverpod StateNotifierProvider works', (WidgetTester tester) async {
    final counterProvider = StateNotifierProvider<Counter, int>((ref) => Counter());

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          home: Scaffold(
            body: Consumer(
              builder: (context, ref, child) {
                final count = ref.watch(counterProvider);
                return Text('Count: $count');
              },
            ),
          ),
        ),
      ),
    );

    expect(find.text('Count: 0'), findsOneWidget);
  });
}

class Counter extends StateNotifier<int> {
  Counter() : super(0);
  
  void increment() => state++;
}