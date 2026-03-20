import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomHeader extends StatelessWidget implements PreferredSizeWidget {
  const CustomHeader({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(80);

  @override
  Widget build(BuildContext context) {
    bool isMobile = MediaQuery.of(context).size.width < 800;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.95),
        border: const Border(bottom: BorderSide(color: Color(0xFFf1f5f9))),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Logo and Title
          InkWell(
            onTap: () => context.go('/'),
            child: Row(
              children: [
                Image.asset(
                  'assets/images/logo.png',
                  width: 48,
                  height: 48,
                  errorBuilder: (context, error, stackTrace) => const Icon(Icons.account_balance, size: 48, color: Color(0xFF1e40af)),
                ),
                const SizedBox(width: 12),
                  const Text(
                    'कुची ग्रामपंचायत',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF0f172a),
                      letterSpacing: -0.5,
                    ),
                  ),
              ],
            ),
          ),

          // Navigation Links (Desktop)
          if (!isMobile)
            Row(
              children: [
                _navLink(context, 'मुख्यपृष्ठ', '/'),
                _navLink(context, 'ग्रामपंचायत विषयी', '/about'),
                _navLink(context, 'सेवा', '/services'),
                _navLink(context, 'सदस्य', '/members'),
                _navLink(context, 'सूचना', '/notices'),
                _navLink(context, 'दालन', '/gallery'),
                _navLink(context, 'संपर्क', '/contact'),
              ],
            ),

          // Mobile Menu Toggle
          if (isMobile)
            IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () {
                Scaffold.of(context).openEndDrawer();
              },
            ),
        ],
      ),
    );
  }

  Widget _navLink(BuildContext context, String title, String path) {
    bool isActive = GoRouterState.of(context).matchedLocation == path;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: InkWell(
        onTap: () => context.go(path),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: isActive ? const Color(0xFF1e40af) : const Color(0xFF334155),
              ),
            ),
            if (isActive)
              Container(
                margin: const EdgeInsets.only(top: 4),
                height: 2,
                width: 20,
                color: const Color(0xFF1e40af),
              ),
          ],
        ),
      ),
    );
  }
}

class MobileDrawer extends StatelessWidget {
  const MobileDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(color: Color(0xFF1e40af)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(5),
                  decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                  child: Image.asset(
                    'assets/images/logo.png',
                    width: 50,
                    height: 50,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'कुची ग्रामपंचायत',
                  style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          _drawerItem(context, Icons.home, 'मुख्यपृष्ठ', '/'),
          _drawerItem(context, Icons.info, 'ग्रामपंचायत विषयी', '/about'),
          _drawerItem(context, Icons.settings, 'सेवा', '/services'),
          _drawerItem(context, Icons.people, 'सदस्य', '/members'),
          _drawerItem(context, Icons.notifications, 'सूचना', '/notices'),
          _drawerItem(context, Icons.collections, 'दालन', '/gallery'),
          _drawerItem(context, Icons.contact_phone, 'संपर्क', '/contact'),
        ],
      ),
    );
  }

  Widget _drawerItem(BuildContext context, IconData icon, String title, String path) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: () {
        Navigator.pop(context);
        context.go(path);
      },
    );
  }
}
