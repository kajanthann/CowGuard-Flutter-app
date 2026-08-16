import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/cow.dart';
import '../providers/app_provider.dart';
import '../utils/constants.dart';
import '../widgets/cow_card.dart';
import '../widgets/cow_map_dialog.dart';
import '../widgets/add_cow_dialog.dart';

class CowsScreen extends StatelessWidget {
  const CowsScreen({super.key});

  void _showMapModal(BuildContext context, Cow cow) {
    showDialog(
      context: context,
      builder: (_) => CowMapDialog(cow: cow),
    );
  }

  void _confirmDelete(BuildContext context, Cow cow) {
    showDialog(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: const Text('Delete Cow'),
        content: Text('Are you sure you want to delete ${cow.name} (${cow.cowId})?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogCtx).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.danger),
            onPressed: () {
              Navigator.of(dialogCtx).pop();
              Provider.of<AppProvider>(context, listen: false).deleteCow(cow.cowId);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('${cow.name} deleted')),
              );
            },
            child: const Text('Delete', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _openAddCowDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => const AddCowDialog(),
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

        final cows = provider.enrichedCows;

        return RefreshIndicator(
          color: AppColors.primary,
          onRefresh: () => provider.fetchData(),
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              /// Header matching Cows.jsx
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Text(
                                'Cows ',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primary,
                                ),
                              ),
                              Text(
                                '(${cows.length})',
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: AppColors.textMuted,
                                ),
                              ),
                            ],
                          ),
                          const Text(
                            'Manage livestock tracking',
                            style: TextStyle(fontSize: 12, color: AppColors.textMuted),
                          ),
                        ],
                      ),
                      ElevatedButton.icon(
                        icon: const Icon(Icons.add, size: 16),
                        label: const Text('Add Cow'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          textStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                        ),
                        onPressed: () => _openAddCowDialog(context),
                      ),
                    ],
                  ),
                ),
              ),

              /// Empty State or Cow List
              if (cows.isEmpty)
                const SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('🐄', style: TextStyle(fontSize: 48)),
                        SizedBox(height: 12),
                        Text(
                          'No cows registered yet',
                          style: TextStyle(fontSize: 15, color: AppColors.textMuted),
                        ),
                      ],
                    ),
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.only(bottom: 20),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final cow = cows[index];
                        return CowCard(
                          cow: cow,
                          onMapTap: () => _showMapModal(context, cow),
                          onDeleteTap: () => _confirmDelete(context, cow),
                        );
                      },
                      childCount: cows.length,
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}