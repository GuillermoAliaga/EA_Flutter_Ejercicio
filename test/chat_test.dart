import 'package:ea_seminari9_flutter/models/message.dart';
import 'package:ea_seminari9_flutter/providers/chat_provider.dart';
import 'package:ea_seminari9_flutter/screens/chat_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

void main() {
  tearDown(() {
    Get.reset();
  });

  group('Message', () {
    test('fromJson y toJson serializan texto, emisor y fecha', () {
      final date = DateTime.utc(2026, 12, 17, 12, 30, 0);
      final json = {
        'text': 'Hola clase',
        'sender': 'Yo',
        'date': date.toIso8601String(),
      };

      final msg = Message.fromJson(json);

      expect(msg.text, 'Hola clase');
      expect(msg.sender, 'Yo');
      expect(msg.date, date);
      expect(msg.toJson(), json);
    });
  });

  group('ChatProvider', () {
    test('send añade el mensaje y llama a notifyListeners()', () {
      final provider = ChatProvider();
      final initialCount = provider.messages.length;
      var notified = 0;
      provider.addListener(() => notified++);

      provider.send('   ');
      expect(provider.messages.length, initialCount);
      expect(notified, 0);

      provider.send('Primer mensaje');
      expect(provider.messages.length, initialCount + 1);
      expect(provider.messages.last.text, 'Primer mensaje');
      expect(provider.messages.last.sender, ChatProvider.currentUser);
      expect(notified, 1);
    });
  });

  group('ChatScreen', () {
    testWidgets('navega a /chat, desactiva Enviar si está vacío y alinea mensajes',
        (tester) async {
      await tester.pumpWidget(
        ChangeNotifierProvider(
          create: (_) => ChatProvider(),
          child: GetMaterialApp(
            initialRoute: '/',
            getPages: [
              GetPage(
                name: '/',
                page: () => Scaffold(
                  body: Center(
                    child: ElevatedButton(
                      onPressed: () => Get.toNamed('/chat'),
                      child: const Text('Ir al chat'),
                    ),
                  ),
                ),
              ),
              GetPage(name: '/chat', page: () => const ChatScreen()),
            ],
          ),
        ),
      );

      await tester.tap(find.text('Ir al chat'));
      await tester.pumpAndSettle();

      // El botón Enviar empieza desactivado
      ElevatedButton sendButton() =>
          tester.widget<ElevatedButton>(find.widgetWithText(ElevatedButton, 'Enviar'));
      expect(sendButton().onPressed, isNull);

      // Al escribir texto, Obx habilita Enviar
      await tester.enterText(find.byType(TextField), 'Hola desde GetX');
      await tester.pump();
      expect(sendButton().onPressed, isNotNull);

      // Al pulsar Enviar, añade el mensaje a la derecha y limpia el campo
      await tester.tap(find.text('Enviar'));
      await tester.pump();

      expect(find.text('Hola desde GetX'), findsOneWidget);
      expect(sendButton().onPressed, isNull);

      // El mensaje del Bot está a la izquierda y el propio a la derecha
      final botAlign = tester.widget<Align>(
        find.ancestor(
          of: find.text('Bot'),
          matching: find.byType(Align),
        ),
      );
      final ownAlign = tester.widget<Align>(
        find.ancestor(
          of: find.text('Hola desde GetX'),
          matching: find.byType(Align),
        ),
      );

      expect(botAlign.alignment, Alignment.centerLeft);
      expect(ownAlign.alignment, Alignment.centerRight);
    });
  });
}
