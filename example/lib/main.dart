import 'package:flutter/material.dart';
import 'package:sticker_widget/sticker_widget.dart';

void main() {
  runApp(const StickerWidgetExampleApp());
}

class StickerWidgetExampleApp extends StatelessWidget {
  const StickerWidgetExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sticker Widget Example',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const StickerWidgetDemo(),
    );
  }
}

class StickerWidgetDemo extends StatefulWidget {
  const StickerWidgetDemo({super.key});

  @override
  State<StickerWidgetDemo> createState() => _StickerWidgetDemoState();
}

class _StickerWidgetDemoState extends State<StickerWidgetDemo> {
  final PictureModel _imageSticker = PictureModel(
    stringUrl: 'https://picsum.photos/200',
    top: 120,
    left: 120,
    scale: 1,
    angle: 0,
    isSelected: true,
  );

  final TextModel _textSticker = TextModel(
    name: 'Hello Sticker',
    textStyle: const TextStyle(
      fontSize: 28,
      color: Colors.black,
      fontWeight: FontWeight.w600,
    ),
    top: 240,
    left: 40,
    scale: 1,
    angle: 0,
    isSelected: false,
    textAlign: TextAlign.left,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sticker Editing Widgets'),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final boundWidth = constraints.maxWidth;
          final boundHeight = constraints.maxHeight;

          return Stack(
            children: [
              Positioned.fill(
                child: Container(
                  color: Colors.grey.shade100,
                  alignment: Alignment.topCenter,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      'Drag, rotate, and resize stickers.\nTap to toggle the handles.\nUse the edit handle to change the text.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                ),
              ),
              StickerWidget(
                boundWidth: boundWidth,
                boundHeight: boundHeight,
                pictureModel: _imageSticker,
              ),
              TextEditingBox(
                boundWidth: boundWidth,
                boundHeight: boundHeight,
                textModel: _textSticker,
              ),
            ],
          );
        },
      ),
    );
  }
}
