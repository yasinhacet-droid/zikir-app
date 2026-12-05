import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../models/dua.dart';
import '../models/zikir.dart';
import '../services/storage_service.dart';

/// Zentrale App-Logik: Zählerstände (Zikir und Gebete), Vibration, Reset.
///
/// Die Oberfläche hört über [ListenableBuilder] auf Änderungen.
class ZikirController extends ChangeNotifier {
  ZikirController({
    required this.storage,
    required this.items,
    this.duas = const [],
  }) {
    for (final zikir in items) {
      _counts[zikir.id] = storage.loadCount(zikir.id);
    }
    for (final dua in duas) {
      _duaCounts[dua.id] = storage.loadCount(_duaKey(dua.id));
    }
    _vibrationEnabled = storage.loadVibration();
  }

  final StorageService storage;
  final List<Zikir> items;
  final List<Dua> duas;

  final Map<String, int> _counts = {};
  final Map<String, int> _duaCounts = {};
  bool _vibrationEnabled = true;

  /// Gebets-Zähler bekommen ein eigenes Präfix, damit sie nie mit
  /// Zikir-IDs kollidieren.
  static String _duaKey(String id) => 'dua_$id';

  bool get vibrationEnabled => _vibrationEnabled;

  // ---------------- Zikir ----------------

  int countOf(Zikir zikir) => _counts[zikir.id] ?? 0;

  /// Fortschritt 0.0 – 1.0 (über dem Ziel bleibt er bei 1.0).
  double progressOf(Zikir zikir) => _progress(countOf(zikir), zikir.target);

  bool isComplete(Zikir zikir) => countOf(zikir) >= zikir.target;

  int get totalCount => _counts.values.fold(0, (sum, value) => sum + value);

  int get completedCount => items.where(isComplete).length;

  void increment(Zikir zikir) {
    final newValue = countOf(zikir) + 1;
    _setCount(zikir, newValue);
    _vibrate(newValue, zikir.target);
  }

  void decrement(Zikir zikir) {
    final current = countOf(zikir);
    if (current > 0) _setCount(zikir, current - 1);
  }

  void reset(Zikir zikir) => _setCount(zikir, 0);

  /// Setzt alle Zikir- und Gebets-Zähler auf 0.
  void resetAll() {
    for (final zikir in items) {
      _counts[zikir.id] = 0;
      storage.saveCount(zikir.id, 0);
    }
    for (final dua in duas) {
      _duaCounts[dua.id] = 0;
      storage.saveCount(_duaKey(dua.id), 0);
    }
    notifyListeners();
  }

  // ---------------- Gebete ----------------

  int duaCountOf(Dua dua) => _duaCounts[dua.id] ?? 0;

  double duaProgressOf(Dua dua) => _progress(duaCountOf(dua), dua.target);

  bool isDuaComplete(Dua dua) =>
      dua.hasCounter && duaCountOf(dua) >= dua.target;

  void incrementDua(Dua dua) {
    if (!dua.hasCounter) return;
    final newValue = duaCountOf(dua) + 1;
    _setDuaCount(dua, newValue);
    _vibrate(newValue, dua.target);
  }

  void decrementDua(Dua dua) {
    final current = duaCountOf(dua);
    if (current > 0) _setDuaCount(dua, current - 1);
  }

  void resetDua(Dua dua) => _setDuaCount(dua, 0);

  // ---------------- Einstellungen ----------------

  void setVibration(bool enabled) {
    _vibrationEnabled = enabled;
    storage.saveVibration(enabled);
    notifyListeners();
  }

  // ---------------- intern ----------------

  double _progress(int count, int target) {
    if (target <= 0) return 0;
    final progress = count / target;
    return progress > 1 ? 1.0 : progress;
  }

  void _vibrate(int newValue, int target) {
    if (!_vibrationEnabled) return;
    if (newValue == target) {
      // Ziel erreicht: deutlich spürbares Feedback
      HapticFeedback.heavyImpact();
    } else {
      HapticFeedback.lightImpact();
    }
  }

  void _setCount(Zikir zikir, int value) {
    _counts[zikir.id] = value;
    storage.saveCount(zikir.id, value);
    notifyListeners();
  }

  void _setDuaCount(Dua dua, int value) {
    _duaCounts[dua.id] = value;
    storage.saveCount(_duaKey(dua.id), value);
    notifyListeners();
  }
}
