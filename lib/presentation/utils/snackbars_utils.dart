import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SnackbarsUtils {
  static void showSuccessfullSnackbar(text, title) {
    Get.snackbar(
      '',
      '',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color.fromARGB(255, 4, 105, 64),
      snackStyle: SnackStyle.FLOATING,
      borderWidth: 2,
      borderColor: const Color.fromARGB(255, 92, 239, 165),
      icon: const Icon(Icons.done, color: Colors.white),
      titleText: Text(
        text,
        style: const TextStyle(
          fontFamily: 'poetsenone',
          fontSize: 20,
          color: Colors.white,
        ),
      ),
      messageText: Text(
        title,
        style: const TextStyle(
          fontFamily: 'poetsenone',
          fontSize: 14,
          color: Colors.white,
        ),
      ),
      colorText: Colors.white,
    );
  }

  static void showErrorSnackbar(text, title) {
    Get.snackbar(
      'Error',
      '',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color.fromARGB(255, 133, 12, 4),
      snackStyle: SnackStyle.FLOATING,
      borderWidth: 2,
      borderColor: const Color.fromARGB(255, 239, 92, 92),
      icon: const Icon(Icons.error, color: Colors.white),
      titleText: Text(
        text,
        style: const TextStyle(
          fontFamily: 'poetsenone',
          fontSize: 20,
          color: Colors.white,
        ),
      ),
      messageText: Text(
        title,
        style: const TextStyle(
          fontFamily: 'poetsenone',
          fontSize: 14,
          color: Colors.white,
        ),
      ),
      colorText: Colors.white,
    );
  }
}
