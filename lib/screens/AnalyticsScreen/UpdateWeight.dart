import 'package:flutter/material.dart';
import 'package:get/get.dart';

void showUpdateWeightDialog(
  BuildContext context,
  String initialValue,
  Function(String) onUpdate,
) {
  TextEditingController _controller = TextEditingController(text: initialValue);

  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: context.theme.cardColor,
        title: Text(
          "Update Weight Goal".tr,
          style: TextStyle(
            color: const Color.fromARGB(255, 119, 255, 8),
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Enter new weight (kg)".tr,
              style: context.theme.textTheme.titleSmall,
            ).paddingOnly(bottom: 10, top: 10),
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              style: context.textTheme.titleSmall,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: const Color.fromARGB(255, 119, 255, 8),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: const Color.fromARGB(255, 119, 255, 8),
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: const Color.fromARGB(255, 119, 255, 8),
                  ),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(); // close dialog
            },
            child: Text(
              "Cancel".tr,
              style: TextStyle(color: context.theme.primaryColor),
            ),
          ),
          TextButton(
            onPressed: () {
              String newWeight = _controller.text.trim();
              onUpdate(newWeight); // pass the new value back
              Navigator.of(context).pop(); // close dialog
            },
            child: Text(
              "Update".tr,
              style: TextStyle(color: context.theme.focusColor),
            ),
          ),
        ],
      );
    },
  );
}
