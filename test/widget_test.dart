import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:video/app/video_app.dart';

void main() {
  testWidgets('VideoApp renders a blank scaffold', (WidgetTester tester) async {
    await tester.pumpWidget(const VideoApp());

    expect(find.byType(Scaffold), findsOneWidget);
  });
}
