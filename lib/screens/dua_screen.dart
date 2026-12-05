import 'package:flutter/material.dart';

import '../models/dua.dart';
import '../state/zikir_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/app_top_bar.dart';
import '../widgets/confirm_dialog.dart';
import '../widgets/gradient_background.dart';
import '../widgets/vibration_toggle.dart';

/// Lese-Ansicht für ein Gebet. Wischen wechselt zum nächsten Gebet.
/// Hat das Gebet eine Zielanzahl, gibt es unten einen Zähler.
class DuaScreen extends StatefulWidget {
  const DuaScreen({
    super.key,
    required this.controller,
    required this.initialIndex,
  });

  final ZikirController controller;
  final int initialIndex;

  @override
  State<DuaScreen> createState() => _DuaScreenState();
}

class _DuaScreenState extends State<DuaScreen> {
  late final PageController _pageController =
      PageController(initialPage: widget.initialIndex);
  late int _index = widget.initialIndex;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final duas = widget.controller.duas;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: buildAppBar(
        title: Text(duas[_index].title),
        actions: [VibrationToggle(controller: widget.controller)],
      ),
      body: GradientBackground(
        child: SafeArea(
          child: PageView.builder(
            controller: _pageController,
            itemCount: duas.length,
            onPageChanged: (index) => setState(() => _index = index),
            itemBuilder: (context, index) => _DuaPage(
              dua: duas[index],
              controller: widget.controller,
            ),
          ),
        ),
      ),
    );
  }
}

class _DuaPage extends StatelessWidget {
  const _DuaPage({required this.dua, required this.controller});

  final Dua dua;
  final ZikirController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
            children: [
              Text(
                dua.arabic,
                textDirection: TextDirection.rtl,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppColors.lightGold,
                  fontSize: 28,
                  height: 1.9,
                ),
              ),
              const SizedBox(height: 20),
              const _SectionLabel('Okunuşu'),
              Text(
                dua.transliteration,
                style: const TextStyle(
                  color: AppColors.cream,
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 16),
              const _SectionLabel('Bedeutung'),
              Text(
                dua.meaning,
                style: const TextStyle(
                  color: AppColors.muted,
                  fontSize: 15,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 16),
              _InfoBox(howOften: dua.howOften, source: dua.source),
            ],
          ),
        ),
        if (dua.hasCounter) _DuaCounterBar(dua: dua, controller: controller),
      ],
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text.toUpperCase(),
        style: const TextStyle(
          color: AppColors.gold,
          fontSize: 12,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}

class _InfoBox extends StatelessWidget {
  const _InfoBox({required this.howOften, required this.source});

  final String howOften;
  final String source;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.cardGreen,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.goldBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.schedule, color: AppColors.gold, size: 18),
              SizedBox(width: 6),
              Text(
                'Wann & wie oft',
                style: TextStyle(
                  color: AppColors.gold,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            howOften,
            style: const TextStyle(
              color: AppColors.cream,
              fontSize: 14,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Quelle: $source',
            style: const TextStyle(color: AppColors.muted, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

/// Zähler unten: großer Button „Gelesen“, dazu −1 und Zurücksetzen.
class _DuaCounterBar extends StatelessWidget {
  const _DuaCounterBar({required this.dua, required this.controller});

  final Dua dua;
  final ZikirController controller;

  Future<void> _confirmReset(BuildContext context) async {
    final confirmed = await showConfirmDialog(
      context,
      title: '${dua.title} zurücksetzen?',
      message: 'Der Zähler wird auf 0 gesetzt.',
    );
    if (confirmed) controller.resetDua(dua);
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final count = controller.duaCountOf(dua);
        final complete = controller.isDuaComplete(dua);

        return Container(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          decoration: const BoxDecoration(
            color: AppColors.darkestGreen,
            border: Border(top: BorderSide(color: AppColors.goldBorder)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: controller.duaProgressOf(dua),
                  minHeight: 6,
                  backgroundColor: AppColors.track,
                  valueColor:
                      const AlwaysStoppedAnimation<Color>(AppColors.gold),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  IconButton(
                    tooltip: 'Minus 1',
                    onPressed:
                        count > 0 ? () => controller.decrementDua(dua) : null,
                    icon: const Icon(Icons.remove),
                    color: AppColors.lightGold,
                  ),
                  Expanded(
                    child: FilledButton(
                      onPressed: () => controller.incrementDua(dua),
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (complete)
                            const Padding(
                              padding: EdgeInsets.only(right: 6),
                              child: Icon(Icons.check_circle, size: 20),
                            ),
                          Text(
                            'Gelesen  $count / ${dua.target}',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Zurücksetzen',
                    onPressed: count > 0 ? () => _confirmReset(context) : null,
                    icon: const Icon(Icons.refresh),
                    color: AppColors.lightGold,
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
