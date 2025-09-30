import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:time_tracker/src/features/authentication/presentation/custom_sign_in_screen.dart';
import 'package:time_tracker/src/features/authentication/presentation/custom_profile_screen.dart';
import 'package:time_tracker/src/features/jobs/presentation/jobs_screen/jobs_screen.dart';
import 'package:time_tracker/src/features/jobs/presentation/edit_job_screen/edit_job_screen.dart';
import 'package:time_tracker/src/features/entries/presentation/entries_screen.dart';
import 'package:time_tracker/src/features/entries/presentation/entry_screen/entry_screen.dart';
import 'package:time_tracker/src/routing/navigation_guard.dart';

enum AppRoute {
  signIn,
  jobs,
  entries,
  account,
  job,
  entry,
}

final goRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/signIn',
    redirect: customRedirect,
    routes: [
      GoRoute(
        path: '/signIn',
        name: AppRoute.signIn.name,
        builder: (context, state) => const CustomSignInScreen(),
      ),
      GoRoute(
        path: '/jobs',
        name: AppRoute.jobs.name,
        builder: (context, state) => const JobsScreen(),
      ),
      GoRoute(
        path: '/entries',
        name: AppRoute.entries.name,
        builder: (context, state) => const EntriesScreen(),
      ),
      GoRoute(
        path: '/account',
        name: AppRoute.account.name,
        builder: (context, state) => const CustomProfileScreen(),
      ),
      GoRoute(
        path: '/job',
        name: AppRoute.job.name,
        builder: (context, state) => const EditJobScreen(),
      ),
      GoRoute(
        path: '/entry',
        name: AppRoute.entry.name,
        builder: (context, state) {
          final jobId = state.uri.queryParameters['jobId'] ?? '';
          final entryId = state.uri.queryParameters['entryId'];
          return EntryScreen(jobId: jobId, entryId: entryId);
        },
      ),
    ],
  );
});
