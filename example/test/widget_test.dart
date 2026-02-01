import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sticker_widget/sticker_widget.dart';

void main() {
  testWidgets('Text sticker renders and toggles selection',
      (WidgetTester tester) async {
    final textModel = TextModel.fromText(
      'Hello Sticker',
      top: 24,
      left: 24,
      textStyle: const TextStyle(fontSize: 18),
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Stack(
            children: [
              StickerWidget(
                boundWidth: 300,
                boundHeight: 300,
                data: textModel,
              ),
            ],
          ),
        ),
      ),
    );

    expect(find.text('Hello Sticker'), findsOneWidget);
    expect(find.byIcon(Icons.edit), findsNothing);

    await tester.tap(find.text('Hello Sticker'));
    await tester.pump();

    expect(find.byIcon(Icons.edit), findsOneWidget);
    expect(textModel.isSelected, true);
  });
}
