import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';
import '../models/transaction.dart';
import 'dummy_data.dart';

/// App-wide state. Screens listen to this and rebuild when data changes.
/// Data is saved in a Hive box. If init() is never called (as in the
/// tests), the store simply works in memory.
class TransactionStore extends ChangeNotifier {
  TransactionStore._();
  static final TransactionStore instance = TransactionStore._();

  static const _boxName = 'allowance_data';

  Box? _box;
  final List<AppTransaction> _items = [...DummyData.seed];
  final Map<ExpenseCategory, double> _limits = {};
  int _nextId = 100;

  // ---- Storage -------------------------------------------------------------

  /// Call once at startup (after Hive.initFlutter()).
  Future<void> init() async {
    _box = await Hive.openBox(_boxName);
    final box = _box!;

    final rawItems = box.get('items') as String?;
    if (rawItems == null) {
      // Very first launch: keep the sample data and save it.
      _save();
      return;
    }

    _items
      ..clear()
      ..addAll((jsonDecode(rawItems) as List)
          .map((e) => AppTransaction.fromMap(Map<String, dynamic>.from(e))));

    _limits.clear();
    final rawLimits = box.get('limits') as String?;
    if (rawLimits != null) {
      (jsonDecode(rawLimits) as Map<String, dynamic>).forEach((name, value) {
        _limits[ExpenseCategory.values.byName(name)] =
            (value as num).toDouble();
      });
    }

    final maxId = _items.fold<int>(0, (m, t) => (t.id ?? 0) > m ? t.id! : m);
    _nextId = (box.get('nextId') as int?) ?? maxId + 1;
    if (_nextId <= maxId) _nextId = maxId + 1;
  }

  void _save() {
    final box = _box;
    if (box == null) return; // in-memory mode (tests)
    box.put('items', jsonEncode(_items.map((t) => t.toMap()).toList()));
    box.put('limits',
        jsonEncode({for (final e in _limits.entries) e.key.name: e.value}));
    box.put('nextId', _nextId);
  }

  void _changed() {
    _save();
    notifyListeners();
  }

  // ---- Getters ---------------------------------------------------------------

  /// Newest first.
  List<AppTransaction> get items {
    final copy = [..._items];
    copy.sort((a, b) {
      final byDate = b.date.compareTo(a.date);
      return byDate != 0 ? byDate : (b.id ?? 0).compareTo(a.id ?? 0);
    });
    return copy;
  }

  /// All money added (allowance + other income). This is the budget.
  double get totalIncome =>
      _items.where((t) => t.isIncome).fold(0.0, (s, t) => s + t.amount);

  double get totalSpent =>
      _items.where((t) => !t.isIncome).fold(0.0, (s, t) => s + t.amount);

  double get remaining => totalIncome - totalSpent;

  /// Expenses on or after [since] (all expenses when null).
  List<AppTransaction> expensesSince(DateTime? since) => _items
      .where((t) => !t.isIncome && (since == null || !t.date.isBefore(since)))
      .toList();

  double spentIn(ExpenseCategory category, {DateTime? since}) =>
      expensesSince(since)
          .where((t) => t.category == category)
          .fold(0.0, (s, t) => s + t.amount);

  // ---- Monthly category limits -----------------------------------------------

  Map<ExpenseCategory, double> get limits => Map.unmodifiable(_limits);

  /// Pass null (or 0 or less) to remove the limit.
  void setLimit(ExpenseCategory category, double? value) {
    if (value == null || value <= 0) {
      _limits.remove(category);
    } else {
      _limits[category] = value;
    }
    _changed();
  }

  // ---- Add / edit / delete -----------------------------------------------------

  void add(AppTransaction t) {
    _items.add(t.copyWith(id: _nextId++));
    _changed();
  }

  void update(AppTransaction t) {
    final i = _items.indexWhere((x) => x.id == t.id);
    if (i == -1) return;
    _items[i] = t;
    _changed();
  }

  void delete(int id) {
    _items.removeWhere((t) => t.id == id);
    _changed();
  }

  /// Puts a deleted item back (used by Undo).
  void restore(AppTransaction t) {
    _items.add(t);
    _changed();
  }

  void clearAll() {
    _items.clear();
    _limits.clear();
    _changed();
  }

  void resetToSample() {
    _items
      ..clear()
      ..addAll(DummyData.seed);
    _limits.clear();
    _changed();
  }
}