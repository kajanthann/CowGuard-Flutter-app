import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../utils/constants.dart';
import '../widgets/farm_map_view.dart';

class LiveMapScreen extends StatelessWidget {
  const LiveMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, provider, child) {
        if (provider.isLoading && provider.cows.isEmpty) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          );
        }

        final outsideCows = provider.outsideCows;
        final lowBatteryCows = provider.lowBatteryCows;

        return RefreshIndicator(
          color: AppColors.primary,
          onRefresh: () => provider.fetchData(),
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.only(bottom: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Header Row with Title & Outside Badge
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Live Map',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                      if (outsideCows.isNotEmpty)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.dangerBg,
                            border: Border.all(color: AppColors.dangerBorder),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '${outsideCows.length} cow${outsideCows.length > 1 ? 's' : ''} outside',
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: AppColors.danger,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),

                /// Map Container (Bounded by default, toggleable to Full)
                Container(
                  height: 320,
                  margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.border),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.04),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: FarmMapView(
                    mode: MapDisplayMode.all,
                    cows: provider.enrichedCows,
                    boundary: provider.boundary,
                    showControls: true,
                    interactive: true,
                  ),
                ),

                const SizedBox(height: 8),

                /// 3-Column Boundary Stats (Points, Inside, Outside)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Row(
                    children: [
                      Expanded(
                        child: _statCard(
                          title: 'Points',
                          value: '${provider.boundary.length}',
                          valueColor: AppColors.textDark,
                          bgColor: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _statCard(
                          title: 'Inside',
                          value: '${provider.insideCount}',
                          valueColor: AppColors.primaryDark,
                          bgColor: AppColors.primaryBg,
                          borderColor: AppColors.primaryBorder,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _statCard(
                          title: 'Outside',
                          value: '${provider.outsideCount}',
                          valueColor: provider.outsideCount > 0 ? AppColors.danger : AppColors.textMuted,
                          bgColor: provider.outsideCount > 0 ? AppColors.dangerBg : Colors.white,
                          borderColor: provider.outsideCount > 0 ? AppColors.dangerBorder : AppColors.border,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                /// Estimated Boundary Area Card
                /// Estimated Boundary Area Card
Container(
  margin: const EdgeInsets.symmetric(horizontal: 14),
  padding: const EdgeInsets.all(14),
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(12),
    border: Border.all(color: AppColors.border),
  ),
  child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      const Row(
        children: [
          Icon(
            Icons.landscape_outlined,
            color: AppColors.primary,
            size: 24,
          ),
          SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Estimated Boundary Area',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
              SizedBox(height: 2),
              Text(
                'Total monitored area',
                style: TextStyle(
                  fontSize: 11,
                  color: AppColors.textMuted,
                ),
              ),
            ],
          ),
        ],
      ),

      Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            '${provider.areaAcres.toStringAsFixed(2)} acres',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryDark,
            ),
          ),
          Text(
            '${provider.areaM2.round()} m²',
            style: const TextStyle(
              fontSize: 11,
              color: AppColors.textMuted,
            ),
          ),
        ],
      ),
    ],
  ),
),

                const SizedBox(height: 10),

                /// Livestock Summary Card
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 14),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.primaryBg,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.primaryBorder),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Row(
                        children: [
                          Text('🐄', style: TextStyle(fontSize: 24)),
                          SizedBox(width: 10),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Livestock Tracked',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.textDark,
                                ),
                              ),
                              Text(
                                'Live geofence monitoring',
                                style: TextStyle(fontSize: 11, color: AppColors.textMuted),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Text(
                        '${provider.totalCows}',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryDark,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                /// Outside Alert Card
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 14),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: outsideCows.isNotEmpty ? AppColors.dangerBg : AppColors.primaryBg,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: outsideCows.isNotEmpty ? AppColors.dangerBorder : AppColors.primaryBorder,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        outsideCows.isNotEmpty ? Icons.warning_amber_rounded : Icons.check_circle_outline,
                        color: outsideCows.isNotEmpty ? AppColors.danger : AppColors.primary,
                        size: 22,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              outsideCows.isNotEmpty
                                  ? '${outsideCows.length} Cow(s) Outside Fence'
                                  : 'All Cows Inside Boundary',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: outsideCows.isNotEmpty ? AppColors.danger : AppColors.primaryDark,
                              ),
                            ),
                            if (outsideCows.isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.only(top: 2),
                                child: Text(
                                  outsideCows.map((c) => c.name).join(', '),
                                  style: const TextStyle(fontSize: 11, color: AppColors.danger),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                /// Low Battery Alert Card (if any)
                if (lowBatteryCows.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 14),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.warningBg,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.warningBorder),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.battery_alert_rounded, color: AppColors.warning, size: 22),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${lowBatteryCows.length} Low Battery Alert',
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.warning,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 2),
                                child: Text(
                                  lowBatteryCows.map((c) => '${c.name} (${c.battery}%)').join(', '),
                                  style: const TextStyle(fontSize: 11, color: AppColors.warning),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _statCard({
    required String title,
    required String value,
    required Color valueColor,
    required Color bgColor,
    Color borderColor = AppColors.border,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: valueColor,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            title,
            style: const TextStyle(fontSize: 11, color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }
}