import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:motion_lab/demos/animated_list_demo.dart';
import 'package:motion_lab/demos/custom_demo.dart';
import 'package:motion_lab/demos/explicit_demo.dart';
import 'package:motion_lab/demos/hero_demo.dart';
import 'package:motion_lab/demos/implicit_demo.dart';
import 'package:motion_lab/demos/staggered_demo.dart';
import 'package:motion_lab/widgets/ring_painter.dart';
import 'package:motion_lab/widgets/wave_painter.dart';

Widget wrap(Widget w) => MaterialApp(home: w);

void main() {
  group('implicit and tween', () {
    testWidgets('box width grows between 100 and 220, then ends at 220',
        (tester) async {
      await tester.pumpWidget(wrap(const ImplicitDemo()));
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pump(); // start
      await tester.pump(const Duration(milliseconds: 300));
      final mid = tester.getSize(find.byKey(const Key('box'))).width;
      expect(mid, greaterThan(100));
      expect(mid, lessThan(220));
      await tester.pumpAndSettle();
      expect(tester.getSize(find.byKey(const Key('box'))).width, 220);
    });

    testWidgets('FadeTransition inside AnimatedOpacity reaches 1.0',
        (tester) async {
      await tester.pumpWidget(wrap(const ImplicitDemo()));
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();
      final fade = tester.widget<FadeTransition>(find.descendant(
        of: find.byType(AnimatedOpacity),
        matching: find.byType(FadeTransition),
      ));
      expect(fade.opacity.value, 1.0);
    });
  });

  group('explicit', () {
    testWidgets('Forward then 1 s shows 50 %', (tester) async {
      await tester.pumpWidget(wrap(const ExplicitDemo()));
      await tester.tap(find.text('Forward'));
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      expect(find.text('50 %'), findsOneWidget);
    });

    testWidgets('staggered box ends 200 wide', (tester) async {
      await tester.pumpWidget(wrap(const StaggeredDemo()));
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();
      expect(tester.getSize(find.byKey(const Key('stagger-box'))).width, 200);
    });
  });

  group('hero and list', () {
    testWidgets('add then delete an item', (tester) async {
      await tester.pumpWidget(wrap(const AnimatedListDemo()));
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 150));
      expect(find.text('Item 4'), findsOneWidget);
      await tester.pumpAndSettle();
      await tester.tap(find.descendant(
        of: find.widgetWithText(ListTile, 'Item 4'),
        matching: find.byIcon(Icons.delete),
      ));
      await tester.pumpAndSettle();
      expect(find.text('Item 4'), findsNothing);
    });

    testWidgets('tapping the first box opens the detail page', (tester) async {
      await tester.pumpWidget(wrap(const HeroDemo()));
      await tester.tap(find.byType(Hero).first);
      await tester.pumpAndSettle();
      expect(find.text('box-0'), findsOneWidget);
    });
  });

  group('custom', () {
    test('RingPainter.shouldRepaint', () {
      expect(RingPainter(0.5).shouldRepaint(RingPainter(0.5)), isFalse);
      expect(RingPainter(0.5).shouldRepaint(RingPainter(0.75)), isTrue);
    });

    testWidgets('CustomDemo runs 1 s and uses a WavePainter', (tester) async {
      await tester.pumpWidget(wrap(const CustomDemo()));
      await tester.pump(const Duration(seconds: 1));
      expect(tester.takeException(), isNull);
      expect(
        find.byWidgetPredicate(
            (w) => w is CustomPaint && w.painter is WavePainter),
        findsOneWidget,
      );
    });
  });
}
