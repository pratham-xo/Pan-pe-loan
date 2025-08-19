import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

class CashCard extends StatelessWidget {
  final String imagePath;
  final RxInt noteCount;

  const CashCard({required this.imagePath, required this.noteCount, super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Image.asset(imagePath, width: MediaQuery.of(context).size.width / 3.5),
          ),

          IconButton(
            onPressed: () {
              if (noteCount.value > 0) noteCount.value--;
            },
            icon: const Icon(Icons.remove),
            color: Colors.orange,
          ),

          Obx(() => Text(noteCount.value.toString(), style: const TextStyle(fontSize: 18))),

          IconButton(
            onPressed: () => noteCount.value++,
            icon: const Icon(Icons.add),
            color: Colors.orange,
          ),
        ],
      ),
    );
  }
}
