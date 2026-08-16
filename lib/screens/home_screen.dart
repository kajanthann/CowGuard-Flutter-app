import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../services/auth_service.dart';
import '../utils/constants.dart';
import '../widgets/cow_header.dart';
import '../widgets/cow_bottom_nav.dart';
import 'live_map_screen.dart';
import 'cows_screen.dart';
import 'devices_screen.dart';
import 'alerts_screen.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  final AuthService _authService = AuthService();
  String _userEmail = 'admin@cowguard.com';

  final List<Widget> _pages = const [
    LiveMapScreen(),
    CowsScreen(),
    DevicesScreen(),
    AlertsScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    final email = await _authService.getUserEmail();
    if (email != null && mounted) {
      setState(() => _userEmail = email);
    }
  }

  Future<void> _logout() async {
    await _authService.logout();
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  void _showProfileModal(BuildContext context) {
    final provider = Provider.of<AppProvider>(context, listen: false);

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 30),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.borderMedium,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: 18),

                  /// Avatar & Info
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: AppColors.primaryBg,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.primaryBorder, width: 2),
                    ),
                    child: const Icon(
                      Icons.account_circle,
                      size: 44,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Administrator',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                  Text(
                    _userEmail,
                    style: const TextStyle(fontSize: 13, color: AppColors.textMuted),
                  ),
                  const SizedBox(height: 16),
                  const Divider(color: AppColors.border),

                  /// Demo Data Switch
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    activeThumbColor: AppColors.primary,
                    activeTrackColor: AppColors.primaryTint,
                    title: const Text(
                      'Demo Data Mode',
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                    ),
                    subtitle: const Text(
                      'Include simulated test cows (COW02-COW05)',
                      style: TextStyle(fontSize: 12, color: AppColors.textMuted),
                    ),
                    value: provider.enableDummyData,
                    onChanged: (val) {
                      provider.toggleDummyData(val);
                      setModalState(() {});
                    },
                  ),

                  const Divider(color: AppColors.border),
                  const SizedBox(height: 8),

                  /// Logout Button
                  SizedBox(
                    width: double.infinity,
                    height: 44,
                    child: OutlinedButton.icon(
                      icon: const Icon(Icons.logout, color: AppColors.danger, size: 18),
                      label: const Text(
                        'Sign Out',
                        style: TextStyle(color: AppColors.danger, fontWeight: FontWeight.bold),
                      ),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppColors.dangerBorder),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      onPressed: () {
                        Navigator.pop(ctx);
                        _logout();
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final alertCount = Provider.of<AppProvider>(context).alerts.length;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CowHeader(
        alertCount: alertCount,
        onNotificationTap: () => setState(() => _currentIndex = 3), // Jump to Alerts tab
        onProfileTap: () => _showProfileModal(context),
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: CowBottomNav(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}