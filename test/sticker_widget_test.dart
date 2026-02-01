import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sticker_widget/sticker_widget.dart';

void main() {
  group('PictureModel', () {
    test('fromUrl applies defaults and serializes to json', () {
      final model = PictureModel.fromUrl('asset://cat.png');

      expect(model.stringUrl, 'asset://cat.png');
      expect(model.top, 0);
      expect(model.left, 0);
      expect(model.scale, 1);
      expect(model.angle, 0);
      expect(model.isSelected, false);

      final json = model.toJson();
      expect(json, {
        'url': 'asset://cat.png',
        'top': 0.0,
        'left': 0.0,
        'angle': 0.0,
        'scale': 1.0,
      });
    });

    test('fromJson hydrates values and resets selection', () {
      final model = PictureModel.fromJson({
        'url': 'https://example.com/img.png',
        'top': 12.5,
        'left': 8.0,
        'angle': 0.4,
        'scale': 2.0,
      });

      expect(model.stringUrl, 'https://example.com/img.png');
      expect(model.top, 12.5);
      expect(model.left, 8.0);
      expect(model.angle, 0.4);
      expect(model.scale, 2.0);
      expect(model.isSelected, false);
    });
  });

  group('TextModel', () {
    test('fromText uses defaults and preserves overrides', () {
      final style = const TextStyle(
        fontFamily: 'Roboto',
        fontSize: 18,
        height: 1.2,
        letterSpacing: 0.5,
        color: Color(0xFF112233),
        backgroundColor: Color(0xFF445566),
        fontWeight: FontWeight.w600,
        fontStyle: FontStyle.italic,
      );

      final model = TextModel.fromText(
        'Hello',
        textStyle: style,
        top: 14,
        left: 9,
        scale: 1.4,
        angle: 0.2,
        isSelected: true,
        textAlign: TextAlign.center,
      );

      expect(model.name, 'Hello');
      expect(model.textStyle, style);
      expect(model.top, 14);
      expect(model.left, 9);
      expect(model.scale, 1.4);
      expect(model.angle, 0.2);
      expect(model.isSelected, true);
      expect(model.textAlign, TextAlign.center);
    });

    test('json round trip keeps values and resets selection', () {
      final style = const TextStyle(
        fontFamily: 'Roboto',
        fontSize: 16,
        height: 1.1,
        letterSpacing: 0.4,
        color: Color(0xFFABCDEF),
        backgroundColor: Color(0xFF101112),
        fontWeight: FontWeight.w500,
        fontStyle: FontStyle.normal,
      );

      final original = TextModel.fromText(
        'Sticker',
        textStyle: style,
        top: 5,
        left: 6,
        scale: 1.2,
        angle: 0.6,
        isSelected: true,
        textAlign: TextAlign.right,
      );

      final json = original.toJson();
      final model = TextModel.fromJson(json);

      expect(model.name, 'Sticker');
      expect(model.top, 5);
      expect(model.left, 6);
      expect(model.scale, 1.2);
      expect(model.angle, 0.6);
      expect(model.textAlign, TextAlign.right);
      expect(model.isSelected, false);

      expect(model.textStyle.fontFamily, 'Roboto');
      expect(model.textStyle.fontSize, 16);
      expect(model.textStyle.height, 1.1);
      expect(model.textStyle.letterSpacing, 0.4);
      expect(model.textStyle.color?.toARGB32(), style.color?.toARGB32());
      expect(
        model.textStyle.backgroundColor?.toARGB32(),
        style.backgroundColor?.toARGB32(),
      );
      expect(model.textStyle.fontWeight, FontWeight.w500);
      expect(model.textStyle.fontStyle, FontStyle.normal);
    });
  });
}
