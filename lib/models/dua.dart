/// Ein Gebet (Dua) mit Text, Umschrift, Bedeutung und Lese-Hinweis.
class Dua {
  const Dua({
    required this.id,
    required this.title,
    required this.arabic,
    required this.transliteration,
    required this.meaning,
    required this.howOften,
    required this.source,
    this.target = 0,
  });

  /// Eindeutige, stabile ID – wird als Speicher-Schlüssel benutzt.
  /// Nicht nachträglich ändern, sonst gehen gespeicherte Zählerstände verloren.
  final String id;

  /// Kurzer Titel, z. B. „Sübhaneke“.
  final String title;

  /// Arabischer Originaltext.
  final String arabic;

  /// Lateinische Umschrift (türkische Lesart).
  final String transliteration;

  /// Deutsche Bedeutung.
  final String meaning;

  /// Wann und wie oft das Gebet gelesen wird.
  final String howOften;

  /// Quelle (Hadith / Diyanet).
  final String source;

  /// Zielanzahl für den Zähler. 0 = kein Zähler (nur Lesen).
  final int target;

  bool get hasCounter => target > 0;
}
