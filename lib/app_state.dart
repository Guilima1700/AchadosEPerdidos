import 'package:flutter/material.dart';
import 'package:me_pdm/data/mock_items.dart';
import 'package:me_pdm/data/mock_user.dart';
import 'package:me_pdm/models/lost_found_item.dart';
import 'package:me_pdm/models/user_model.dart';

class AppStateScope extends InheritedNotifier<ValueNotifier<int>> {
  final AppState appState;

  const AppStateScope({
    super.key,
    required this.appState,
    required super.notifier,
    required super.child,
  });

  static AppState of(BuildContext context) {
    final scope =
        context.dependOnInheritedWidgetOfExactType<AppStateScope>();
    assert(scope != null, 'AppStateScope não encontrado na árvore.');
    return scope!.appState;
  }
}

class AppState {
  final ValueNotifier<int> notifier = ValueNotifier<int>(0);

  final List<LostFoundItem> items = [...initialMockItems];
  final List<String> categories = [...initialCategories];
  UserModel currentUser = initialMockUser;

  void notify() {
    notifier.value++;
  }

  void addItem(LostFoundItem item) {
    items.insert(0, item);
    notify();
  }

  void addCategory(String category) {
    if (!categories.contains(category)) {
      categories.add(category);
      categories.sort();
      notify();
    }
  }

  void updateUser(UserModel user) {
    currentUser = user;
    notify();
  }

  void toggleFavorite(LostFoundItem item) {
    final index = items.indexOf(item);
    if (index != -1) {
      items[index] = items[index].copyWith(
        isFavorite: !items[index].isFavorite,
      );
      notify();
    }
  }

  void markResolved(LostFoundItem item) {
    final index = items.indexOf(item);
    if (index != -1) {
      items[index] = items[index].copyWith(isResolved: true);
      notify();
    }
  }
}