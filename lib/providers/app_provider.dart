import 'package:flutter/foundation.dart';

class AppProvider with ChangeNotifier {
  bool _isLoading = false;
  String? _selectedDJId;
  String? _errorMessage;

  bool get isLoading => _isLoading;
  String? get selectedDJId => _selectedDJId;
  String? get errorMessage => _errorMessage;

  void setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void selectDJ(String djId) {
    _selectedDJId = djId;
    notifyListeners();
  }

  void clearDJSelection() {
    _selectedDJId = null;
    notifyListeners();
  }

  void setError(String? error) {
    _errorMessage = error;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}