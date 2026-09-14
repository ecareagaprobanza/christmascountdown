import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

/// Renders whatever's inside a [RepaintBoundary] (identified by [boundaryKey])
/// to a PNG and shares it via the platform share sheet — the "share
/// countdown state or Advent Calendar day content as an image card"
/// requirement. Works on anything already on screen; callers just need to
/// wrap the widget they want captured in a `RepaintBoundary` with a
/// `GlobalKey`.
abstract final class ShareImageService {
  static Future<void> captureAndShare({
    required GlobalKey boundaryKey,
    required String shareText,
    String fileName = 'christmas-countdown.png',
  }) async {
    final boundary = boundaryKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
    if (boundary == null) return;

    // 3x for a crisp share image regardless of the device's own pixel ratio.
    final image = await boundary.toImage(pixelRatio: 3.0);
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    if (byteData == null) return;
    final pngBytes = byteData.buffer.asUint8List();

    final file = await _writeTempFile(pngBytes, fileName);
    await SharePlus.instance.share(
      ShareParams(text: shareText, files: [XFile(file.path)]),
    );
  }

  static Future<File> _writeTempFile(Uint8List bytes, String fileName) async {
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/$fileName');
    return file.writeAsBytes(bytes, flush: true);
  }
}
