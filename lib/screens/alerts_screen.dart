import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/alert.dart';
import '../providers/app_provider.dart';
import '../utils/constants.dart';
import '../widgets/alert_card.dart';
import '../widgets/alert_map_dialog.dart';

class AlertsScreen extends StatefulWidget {
  const AlertsScreen({super.key});

  @override
  State<AlertsScreen> createState() => _AlertsScreenState();
}

class _AlertsScreenState extends State<AlertsScreen> {
  String _filter = 'all'; // 'all' | 'critical' | 'warning'

  void _showAlertMap(BuildContext context, AlertItem alert) {
    showDialog(
      context: context,
      builder: (_) => AlertMapDialog(alert: alert),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, provider, child) {
        if (provider.isLoading && provider.cows.isEmpty) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          );
        }

        final allAlerts = provider.alerts;
        final filteredAlerts = _filter == 'all'
            ? allAlerts
            : allAlerts.where((a) => a.severity == _filter).toList();

        return RefreshIndicator(
          color: AppColors.primary,
          onRefresh: () => provider.fetchData(),
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              /// Header matching Alerts.jsx
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Text(
                            'Alerts ',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: AppColors.danger,
                            ),
                          ),
                          if (allAlerts.isNotEmpty)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: AppColors.dangerBg,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: AppColors.dangerBorder),
                              ),
                              child: Text(
                                '${allAlerts.length}',
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.danger,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 10),

                      /// Filter Pills (ALL, CRITICAL, WARNING)
                      Row(
                        children: [
                          _filterPill('all', 'ALL'),
                          const SizedBox(width: 8),
                          _filterPill('critical', 'CRITICAL'),
                          const SizedBox(width: 8),
                          _filterPill('warning', 'WARNING'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              /// Empty State or Alert Cards
              if (filteredAlerts.isEmpty)
                const SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.check_circle_outline_rounded, size: 48, color: AppColors.primary),
                        SizedBox(height: 12),
                        Text(
                          'No Active Alerts 🎉',
                          style: TextStyle(fontSize: 15, color: AppColors.textMuted),
                        ),
                      ],
                    ),
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.only(bottom: 20, top: 4),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final alert = filteredAlerts[index];
                        return AlertCard(
                          alert: alert,
                          onViewMapTap: () => _showAlertMap(context, alert),
                        );
                      },
                      childCount: filteredAlerts.length,
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _filterPill(String filterKey, String label) {
    final bool isSelected = _filter == filterKey;

    return GestureDetector(
      onTap: () => setState(() => _filter = filterKey),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.textDark : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppColors.textDark : AppColors.borderMedium,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: isSelected ? Colors.white : AppColors.textDark,
          ),
        ),
      ),
    );
  }
}