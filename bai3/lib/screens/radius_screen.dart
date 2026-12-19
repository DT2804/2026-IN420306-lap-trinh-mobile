import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../controllers/container_dimension_controller.dart';

class RadiusScreen extends StatefulWidget {
  const RadiusScreen({super.key});

  @override
  State<RadiusScreen> createState() => _RadiusScreenState();
}

class _RadiusScreenState extends State<RadiusScreen> {
  final _inputCtrl = TextEditingController();

  @override
  void dispose() {
    _inputCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Provider - Bán kính')),
      body: Consumer<ContainerDimensionController>(
        builder: (context, controller, child) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text('Bán kính hiện tại: ${controller.radius.toStringAsFixed(0)} px'),
                const SizedBox(height: 16),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: controller.radius * 2,
                  height: controller.radius * 2,
                  decoration: const BoxDecoration(
                    color: Colors.teal,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(height: 24),
                TextField(
                  controller: _inputCtrl,
                  keyboardType: TextInputType.number,
                  // Bước 3: chỉ cho phép gõ các chữ số 0-9
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: InputDecoration(
                    labelText: 'Nhập bán kính mới (10 - 200)',
                    border: const OutlineInputBorder(),
                    errorText: controller.errorText, // chữ đỏ dưới ô
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () => context
                      .read<ContainerDimensionController>()
                      .updateRadius(_inputCtrl.text),
                  child: const Text('Cập nhật'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
