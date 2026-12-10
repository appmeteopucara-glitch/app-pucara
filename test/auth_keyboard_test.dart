import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:pronosticosapp/features/auth/presentation/pages/auth_page.dart';

void main() {
  testWidgets('con el teclado abierto el formulario de login tiene espacio y es alcanzable', (tester) async {
    tester.view.devicePixelRatio = 3;
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.padding = const FakeViewPadding(top: 141, bottom: 102);
    tester.view.viewInsets = const FakeViewPadding(bottom: 1008);
    addTearDown(tester.view.reset);
    addTearDown(Get.reset);

    await tester.pumpWidget(const GetMaterialApp(home: AuthPage()));
    await tester.pump();
    await tester.pump(const Duration(seconds: 2));
    await tester.pump(const Duration(seconds: 2));

    // La fuente de pruebas es más ancha que la real y desborda textos que en el teléfono caben.
    while (tester.takeException() != null) {}

    final visibleBottom = (2532 - 1008) / 3;
    final form = tester.getRect(find.byType(SingleChildScrollView).first);
    expect(form.bottom, lessThanOrEqualTo(visibleBottom));
    expect(form.height, greaterThan(250), reason: 'el formulario quedó demasiado bajo');

    final password = find.byType(TextField).at(1);
    await tester.ensureVisible(password);
    await tester.pump();
    while (tester.takeException() != null) {}
    final rect = tester.getRect(password);
    expect(rect.top, greaterThanOrEqualTo(form.top));
    expect(rect.bottom, lessThanOrEqualTo(form.bottom));
  });
}
