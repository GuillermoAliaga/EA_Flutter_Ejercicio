import 'package:flutter/material.dart';
import 'package:get/get.dart';

// GETX: controlador del campo de texto del chat.
// Guarda el texto escrito en una variable .obs para activar/desactivar
// el botón Enviar con Obx sin usar setState.
class ChatController extends GetxController {
  final textController = TextEditingController();
  final text = ''.obs;

  bool get canSend => text.value.trim().isNotEmpty;

  void onTextChanged(String value) {
    text.value = value;
  }

  void clear() {
    textController.clear();
    text.value = '';
  }

  @override
  void onClose() {
    textController.dispose();
    super.onClose();
  }
}
