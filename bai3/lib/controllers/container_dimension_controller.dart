import 'package:flutter/foundation.dart';

class ContainerDimensionController extends ChangeNotifier {
  static const double minRadius = 10;
  static const double maxRadius = 200;

  double _radius = 50.0;
  String? _errorText;

  double get radius => _radius;
  String? get errorText => _errorText;

  /// Nhận chuỗi người dùng nhập, kiểm tra rồi cập nhật bán kính.
  void updateRadius(String input) {
    final value = double.tryParse(input);
    if (value == null) {
      _errorText = 'Vui lòng nhập một số';
    } else if (value < minRadius || value > maxRadius) {
      _errorText = 'Bán kính phải từ 10 đến 200 pixel';
    } else {
      _radius = value;
      _errorText = null;
    }
    notifyListeners();
  }
}
