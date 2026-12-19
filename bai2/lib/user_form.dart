import 'package:flutter/material.dart';

class UserForm extends StatefulWidget {
  const UserForm({super.key});

  @override
  State<UserForm> createState() => _UserFormState();
}

class _UserFormState extends State<UserForm> {
  final _formKey = GlobalKey<FormState>();
  final _lastNameCtrl = TextEditingController();
  final _firstNameCtrl = TextEditingController();
  final _dobCtrl = TextEditingController();

  String _gender = 'Nam';
  double _age = 18;

  @override
  void dispose() {
    _lastNameCtrl.dispose();
    _firstNameCtrl.dispose();
    _dobCtrl.dispose();
    super.dispose();
  }

  String? _validateName(String? value) {
    if (value == null || value.trim().isEmpty) return 'Không được để trống';
    if (value.trim().length <= 3) return 'Phải nhập trên 3 ký tự';
    return null;
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2005, 1, 1),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      _dobCtrl.text = '${picked.day}/${picked.month}/${picked.year}';
    }
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final fullName = '${_lastNameCtrl.text} ${_firstNameCtrl.text}';
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Chúc mừng!'),
        content: Text('Đã lưu thông tin của $fullName\n'
            'Giới tính: $_gender · Tuổi: ${_age.round()}\n'
            'Ngày sinh: ${_dobCtrl.text}'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              _resetForm();
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _resetForm() {
    _formKey.currentState!.reset();
    _lastNameCtrl.clear();
    _firstNameCtrl.clear();
    _dobCtrl.clear();
    setState(() {
      _gender = 'Nam';
      _age = 18;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _lastNameCtrl,
                    decoration: const InputDecoration(
                        labelText: 'Họ', border: OutlineInputBorder()),
                    validator: _validateName,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: _firstNameCtrl,
                    decoration: const InputDecoration(
                        labelText: 'Tên', border: OutlineInputBorder()),
                    validator: _validateName,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Text('Giới tính'),
            RadioGroup<String>(
              groupValue: _gender,
              onChanged: (v) => setState(() => _gender = v!),
              child: const Row(
                children: [
                  Radio<String>(value: 'Nam'),
                  Text('Nam'),
                  SizedBox(width: 24),
                  Radio<String>(value: 'Nữ'),
                  Text('Nữ'),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Text('Độ tuổi: ${_age.round()}'),
            Slider(
              value: _age,
              min: 0,
              max: 100,
              divisions: 100,
              label: _age.round().toString(),
              onChanged: (v) => setState(() => _age = v),
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: _dobCtrl,
              readOnly: true,
              onTap: _pickDate,
              decoration: InputDecoration(
                labelText: 'Ngày sinh',
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.calendar_today),
                  onPressed: _pickDate,
                ),
              ),
              validator: (v) =>
              (v == null || v.isEmpty) ? 'Vui lòng chọn ngày sinh' : null,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _submit,
                child: const Text('Gửi thông tin'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
