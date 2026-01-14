// congratulations_viewmodel.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CongratulationsState {
  final Animation<double> fadeAnimation;
  final Animation<double> scaleAnimation;
  CongratulationsState({
    required this.fadeAnimation,
    required this.scaleAnimation,
  });
}

class CongratulationsViewModel extends StateNotifier<CongratulationsState> {
  final AnimationController mainController;
  final AnimationController confettiController;

  CongratulationsViewModel(TickerProvider vsync)
      : mainController = AnimationController(
    vsync: vsync,
    duration: const Duration(milliseconds: 1200),
  ),
        confettiController = AnimationController(
          vsync: vsync,
          duration: const Duration(milliseconds: 2000),
        ),
        super(
        CongratulationsState(
          fadeAnimation: const AlwaysStoppedAnimation(0),
          scaleAnimation: const AlwaysStoppedAnimation(1),
        ),
      ) {
    final fade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: mainController, curve: const Interval(0.0, 0.6)),
    );
    final scale = Tween<double>(begin: 0.8, end: 1).animate(
      CurvedAnimation(parent: mainController, curve: Curves.elasticOut),
    );

    state = CongratulationsState(fadeAnimation: fade, scaleAnimation: scale);

    mainController.forward();
    confettiController.repeat();
  }

  @override
  void dispose() {
    mainController.dispose();
    confettiController.dispose();
    super.dispose();
  }
}

final congratulationsProvider = StateNotifierProvider.autoDispose
    .family<CongratulationsViewModel, CongratulationsState, TickerProvider>((ref, vsync) {
  return CongratulationsViewModel(vsync); // ✅ FIXED
});
