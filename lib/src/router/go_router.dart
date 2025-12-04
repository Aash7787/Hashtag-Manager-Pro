import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_demo_hashtags/src/pages/screen_a.dart';
import 'package:flutter_demo_hashtags/src/pages/screen_b.dart';
import 'package:flutter_demo_hashtags/src/pages/screen_c.dart';
import 'package:go_router/go_router.dart';

final router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: ScreenA.name,
      pageBuilder: (context, state) => MaterialPage(child: ScreenA()),
    ),
    GoRoute(
      path: '/b',
      name: ScreenB.name,
      pageBuilder: (context, state) => CupertinoPage(child: ScreenB()),
    ),
    GoRoute(
      path: '/c',
      name: ScreenC.name,
      pageBuilder: (context, state) => CupertinoPage(child: ScreenC(phrase: state.extra as String?,)),
    ),
  ],
);
