import 'package:go_router/go_router.dart';
import 'models/data_pendaftar.dart';
import 'pages/login_page.dart';
import 'pages/lupa_sandi_page.dart';
import 'pages/register_page.dart';
import 'pages/ringkasan_page.dart';
import 'pages/welcome_page.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(
      path: '/login',
      name: 'login',
      builder: (context, state) => const LoginPage(),
    ),
    GoRoute(
      path: '/register',
      name: 'register',
      builder: (context, state) => const RegisterPage(),
    ),
    GoRoute(
      path: '/ringkasan',
      name: 'ringkasan',
      builder: (context, state) {
        // Menerima objek model DataPendaftar
        final data = state.extra as DataPendaftar;
        return RingkasanPage(data: data);
      },
    ),
    GoRoute(
      path: '/lupa-sandi',
      name: 'lupa-sandi',
      builder: (context, state) => const LupaSandiPage(),
    ),
    GoRoute(
      path: '/welcome',
      name: 'welcome',
      builder: (context, state) {
        final nama = state.extra as String? ?? 'Pengguna';
        return WelcomePage(nama: nama);
      },
    ),
  ],
);