import 'package:go_router/go_router.dart';
import 'package:drawer/core/widget_keys/widget_keys.dart';

import 'package:drawer/splash_screen.dart';
import 'app_routes.dart';

final goRouter = GoRouter(
  initialLocation: AppRoutes.splash,
  navigatorKey: rootNavKey,
  routes: [
    GoRoute(
      path: AppRoutes.splash,
      builder: (context, state) => const SplashScreen(),
    ),
    // GoRoute(
    //   path: AppRoutes.posts,
    //   builder: (context, state) => const PostsPage(),
    // ),
    // GoRoute(
    //   path: '${AppRoutes.posts}/details',
    //   builder: (context, state) {
    //     final post = state.extra; // Expecting Post object
    //     if (post == null) {
    //       return const Scaffold(body: Center(child: Text('No post data')));
    //     }
    //     return PostDetailsPage(post: post as Post);
    //   },
    // ),
  ],
);
