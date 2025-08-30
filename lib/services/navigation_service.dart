import 'package:flutter/material.dart';

/// Navigation Service following architecture guidelines
/// Single source for all navigation operations
class NavigationService {
  static final NavigationService _instance = NavigationService._internal();
  factory NavigationService() => _instance;
  NavigationService._internal();
  
  final GlobalKey<NavigatorState> navigationKey = GlobalKey<NavigatorState>();
  
  BuildContext? get context => navigationKey.currentContext;
  NavigatorState? get navigator => navigationKey.currentState;
  
  /// Push a new route
  Future<T?> pushNamed<T extends Object?>(
    String routeName, {
    Object? arguments,
  }) async {
    return navigator?.pushNamed<T>(routeName, arguments: arguments);
  }
  
  /// Push and replace current route
  Future<T?> pushReplacementNamed<T extends Object?, TO extends Object?>(
    String routeName, {
    Object? arguments,
    TO? result,
  }) async {
    return navigator?.pushReplacementNamed<T, TO>(
      routeName,
      arguments: arguments,
      result: result,
    );
  }
  
  /// Push and clear all previous routes
  Future<T?> pushNamedAndClearStack<T extends Object?>(
    String routeName, {
    Object? arguments,
  }) async {
    return navigator?.pushNamedAndRemoveUntil<T>(
      routeName,
      (route) => false,
      arguments: arguments,
    );
  }
  
  /// Pop current route
  void pop<T extends Object?>([T? result]) {
    navigator?.pop<T>(result);
  }
  
  /// Pop until specific route
  void popUntil(String routeName) {
    navigator?.popUntil(ModalRoute.withName(routeName));
  }
  
  /// Check if can pop
  bool canPop() {
    return navigator?.canPop() ?? false;
  }
  
  /// Show modal bottom sheet
  Future<T?> showBottomSheet<T>({
    required Widget child,
    bool isScrollControlled = false,
    bool isDismissible = true,
    bool enableDrag = true,
    Color? backgroundColor,
    double? elevation,
    ShapeBorder? shape,
  }) {
    if (context == null) return Future.value(null);
    
    return showModalBottomSheet<T>(
      context: context!,
      isScrollControlled: isScrollControlled,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      backgroundColor: backgroundColor,
      elevation: elevation,
      shape: shape,
      builder: (_) => child,
    );
  }
  
  /// Show dialog
  Future<T?> showAppDialog<T>({
    required Widget child,
    bool barrierDismissible = true,
    Color? barrierColor,
  }) {
    if (context == null) return Future.value(null);
    
    return showDialog<T>(
      context: context!,
      barrierDismissible: barrierDismissible,
      barrierColor: barrierColor,
      builder: (context) => child,
    );
  }
  
  /// Show snackbar
  void showSnackBar({
    required String message,
    SnackBarAction? action,
    Duration duration = const Duration(seconds: 4),
    Color? backgroundColor,
  }) {
    if (context == null) return;
    
    final messengerState = ScaffoldMessenger.of(context!);
    messengerState.hideCurrentSnackBar();
    messengerState.showSnackBar(
      SnackBar(
        content: Text(message),
        action: action,
        duration: duration,
        backgroundColor: backgroundColor,
      ),
    );
  }
}