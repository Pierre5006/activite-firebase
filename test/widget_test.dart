import 'package:flutter_test/flutter_test.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_core_platform_interface/src/pigeon/mocks.dart';
import 'package:activite_firebase/main.dart';

void main() {
  testWidgets('Affiche la page d’accueil', (WidgetTester tester) async {
    setupFirebaseCoreMocks();
    await Firebase.initializeApp();
    await tester.pumpWidget(const MonApplication());
    await tester.pump();

    expect(find.text('Magazine Infos'), findsOneWidget);
    expect(find.text('Bienvenue au Magazine Infos'), findsOneWidget);
  });
}
