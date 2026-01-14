import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/congratulation_screen.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/email_verification_screen.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/exhibition_screen.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/layout_floor_plan_screen.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/login_screen.dart';
import 'package:riverpod_sm_practise/features/auth/viewmodel/login_viewmodel.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/signup_screen.dart';
import '../../features/auth/presentation/welcome_screen.dart';


final appRouter = GoRouter(
  initialLocation: '/welcome',
  routes: [
    GoRoute(
      path: '/welcome',
      name: 'welcome',
      builder: (context, state) => const WelcomeScreen(),
    ),
    GoRoute(
      path: '/signup',
      name: 'signup',
      builder: (context, state) =>  SignUpScreen(),
    ),
    GoRoute(
      path: '/email',
      name: 'email',
      builder: (context, state) {
        final email = state.extra as String; // retrieve passed email
        return EmailVerificationScreen(email: email);
      },
    ),
    GoRoute(
      path: '/conratulations',
      name: 'conratulations',
      builder: (context, state) => const CongratulationsScreen(),
    ),


    GoRoute(
      path: '/login',
      name: 'login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/exhibition',
      name: 'exhibition',
      builder: (context, state) => const ExploreScreen(),
    ),
    GoRoute(
      path: '/layout',
      builder: (context, state) {
        final layoutUrl = state.extra as String;
        return LayoutFloorPlanScreen(layoutUrl: layoutUrl);
      },
    ),

  ],
);
