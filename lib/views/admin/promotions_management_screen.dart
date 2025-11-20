import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/index.dart';
import '../../providers/index.dart';
import '../../widgets/index.dart';

class PromotionsManagementScreen extends ConsumerWidget {
  const PromotionsManagementScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final promotionsAsync = ref.watch(promotionsProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Promotions'),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              _showPromotionDialog(context, ref);
            },
          ),
        ],
      ),
      body: promotionsAsync.when(
        loading: () =>
            const LoadingWidget(message: 'Loading promotions...'),
        error: (error, stackTrace) => CustomErrorWidget(
          message: error.toString(),
          onRetry: () => ref.refresh(promotionsProvider),
        ),
        data: (promotions) {
          if (promotions.isEmpty) {
            return const EmptyStateWidget(
              title: 'No promotions',
              description: 'Create your first promotion to get started.',
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: promotions.length,
            separatorBuilder: (context, index) =>
                const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final promotion = promotions[index];

              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              promotion.title,
                              style:
                                  theme.textTheme.bodySmall?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: promotion.isValid
                                  ? Colors.green.withOpacity(0.1)
                                  : Colors.red.withOpacity(0.1),
                              borderRadius:
                                  BorderRadius.circular(12),
                            ),
                            child: Text(
                              promotion.isValid
                                  ? 'Active'
                                  : 'Inactive',
                              style:
                                  theme.textTheme.labelSmall?.copyWith(
                                color: promotion.isValid
                                    ? Colors.green
                                    : Colors.red,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        promotion.description,
                        style: theme.textTheme.labelSmall,
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Value: ${promotion.type == PromotionType.percentageDiscount ? '${promotion.value.toStringAsFixed(0)}%' : '\$${promotion.value.toStringAsFixed(2)}'}',
                                style:
                                    theme.textTheme.bodySmall?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: theme.colorScheme.primary,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Valid until: ${promotion.endDate.toLocal().toString().split(' ')[0]}',
                                style: theme.textTheme.labelSmall,
                              ),
                            ],
                          ),
                          PopupMenuButton(
                            itemBuilder: (context) => [
                              PopupMenuItem(
                                child: const Text('Edit'),
                                onTap: () {
                                  _showPromotionDialog(
                                    context,
                                    ref,
                                    promotion: promotion,
                                  );
                                },
                              ),
                              PopupMenuItem(
                                child: const Text('Delete'),
                                onTap: () {
                                  // TODO: Implement delete
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  void _showPromotionDialog(BuildContext context, WidgetRef ref,
      {Promotion? promotion}) {
    final titleController =
        TextEditingController(text: promotion?.title ?? '');
    final descriptionController =
        TextEditingController(text: promotion?.description ?? '');

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(promotion == null
            ? 'Add Promotion'
            : 'Edit Promotion'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration:
                    const InputDecoration(labelText: 'Title'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: descriptionController,
                decoration: const InputDecoration(
                  labelText: 'Description',
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 12),
              TextField(
                decoration: const InputDecoration(
                  labelText: 'Value',
                ),
                keyboardType:
                    const TextInputType.numberWithOptions(
                  decimal: true,
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              // TODO: Implement save promotion
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}
