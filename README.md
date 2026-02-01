# sticker_widget

Core sticker widgets used by sticker_editor_plus.

## Features

- Draggable, rotatable, and resizable sticker box UI.
- Selection handles (rotate / resize / delete).
- Simple models for image and text stickers.
- Built-in text edit handle for changing the string.

## Getting started

Add the dependency:

```yaml
dependencies:
  sticker_widget: ^0.0.1
```

Then import:

```dart
import 'package:sticker_widget/sticker_widget.dart';
```

## Usage

```dart
class StickerDemo extends StatefulWidget {
  const StickerDemo({super.key});

  @override
  State<StickerDemo> createState() => _StickerDemoState();
}

class _StickerDemoState extends State<StickerDemo> {
  final PictureModel imageSticker = PictureModel(
    stringUrl: 'https://picsum.photos/200',
    top: 120,
    left: 120,
    scale: 1,
    angle: 0,
    isSelected: true,
  );

  final TextModel textSticker = TextModel(
    name: 'Hello Sticker',
    textStyle: const TextStyle(fontSize: 28, color: Colors.black),
    top: 240,
    left: 40,
    scale: 1,
    angle: 0,
    isSelected: false,
    textAlign: TextAlign.left,
  );

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Stack(
          children: [
            StickerWidget(
              boundWidth: constraints.maxWidth,
              boundHeight: constraints.maxHeight,
              pictureModel: imageSticker,
            ),
            TextEditingBox(
              boundWidth: constraints.maxWidth,
              boundHeight: constraints.maxHeight,
              textModel: textSticker,
            ),
          ],
        );
      },
    );
  }
}
```

## Example

```bash
cd example
flutter run
```

## Notes

- `StickerWidget` uses a URL or asset path for `stringUrl`.
- `TextEditingBox` only edits the string; styling can be handled by a higher-level editor.
