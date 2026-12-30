import 'package:flutter/widgets.dart';

import 'widgets/curved_tab_bar.dart';

class AppState extends ChangeNotifier {
  AppTab _tab = AppTab.play;

  AppTab get tab => _tab;

  void selectTab(AppTab tab) {
    if (tab == _tab) return;
    _tab = tab;
    notifyListeners();
  }
}

class AppStateScope extends InheritedNotifier<AppState> {
  const AppStateScope({super.key, required AppState state, required super.child})
    : super(notifier: state);

  static AppState of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<AppStateScope>()!.notifier!;
  }

  static AppState read(BuildContext context) {
    return context.getInheritedWidgetOfExactType<AppStateScope>()!.notifier!;
  }
}
