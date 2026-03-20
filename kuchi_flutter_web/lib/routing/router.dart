import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../screens/home_page.dart';
import '../screens/about_page.dart';
import '../screens/services_page.dart';
import '../screens/members_page.dart';
import '../screens/notices_page.dart';
import '../screens/contact_page.dart';
import '../screens/gallery_page.dart';
import '../screens/forms/birth_form.dart';
import '../screens/forms/death_form.dart';
import '../screens/forms/marriage_form.dart';

final GoRouter AppRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomePage(),
    ),
    GoRoute(
      path: '/about',
      builder: (context, state) => const AboutPage(),
    ),
    GoRoute(
      path: '/services',
      builder: (context, state) => const ServicesPage(),
    ),
    GoRoute(
      path: '/members',
      builder: (context, state) => const MembersPage(),
    ),
    GoRoute(
      path: '/notices',
      builder: (context, state) => const NoticesPage(),
    ),
    GoRoute(
      path: '/contact',
      builder: (context, state) => const ContactPage(),
    ),
    GoRoute(
      path: '/gallery',
      builder: (context, state) => const GalleryPage(),
    ),
    GoRoute(
      path: '/form/birth',
      builder: (context, state) => const BirthCertificateForm(),
    ),
    GoRoute(
      path: '/form/death',
      builder: (context, state) => const DeathCertificateForm(),
    ),
    GoRoute(
      path: '/form/marriage',
      builder: (context, state) => const MarriageRegistrationForm(),
    ),
  ],
);
