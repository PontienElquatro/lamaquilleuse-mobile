import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 120,
            floating: true,
            snap: true,
            backgroundColor: AppColors.white,
            elevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                color: AppColors.white,
                padding: const EdgeInsets.fromLTRB(20, 60, 20, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text('Bonjour 👋', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary)),
                          Text('Trouvez votre maquilleuse', style: Theme.of(context).textTheme.titleLarge),
                        ]),
                        CircleAvatar(backgroundColor: AppColors.primary.withOpacity(0.1), child: const Icon(Icons.notifications_outlined, color: AppColors.primary)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Barre de recherche
                  TextField(
                    decoration: InputDecoration(
                      hintText: 'Ville, spécialité...',
                      prefixIcon: const Icon(Icons.search, color: AppColors.textHint),
                      suffixIcon: Container(
                        margin: const EdgeInsets.all(6),
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(10)),
                        child: const Icon(Icons.tune, color: AppColors.white, size: 18),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),

                  // Catégories
                  Text('Spécialités', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: AppSpacing.sm),
                  SizedBox(
                    height: 40,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: const [
                        _CategoryChip(label: '💍 Mariage', selected: true),
                        _CategoryChip(label: '🌙 Soirée'),
                        _CategoryChip(label: '📸 Shooting'),
                        _CategoryChip(label: '🎨 SFX'),
                        _CategoryChip(label: '✨ Quotidien'),
                        _CategoryChip(label: '🎭 Scène'),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),

                  // Tendances
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Text('Tendances', style: Theme.of(context).textTheme.titleMedium),
                    TextButton(onPressed: () {}, child: const Text('Voir tout', style: TextStyle(color: AppColors.primary))),
                  ]),
                  const SizedBox(height: AppSpacing.sm),

                  // Cards placeholder
                  SizedBox(
                    height: 220,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: 5,
                      separatorBuilder: (_, __) => const SizedBox(width: 12),
                      itemBuilder: (_, i) => const _ArtistCardPlaceholder(),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),

                  // Près de chez vous
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Text('Près de chez vous', style: Theme.of(context).textTheme.titleMedium),
                    TextButton(onPressed: () {}, child: const Text('Voir tout', style: TextStyle(color: AppColors.primary))),
                  ]),
                  const SizedBox(height: AppSpacing.sm),
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 3,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (_, i) => const _ArtistRowPlaceholder(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;
  final bool   selected;
  const _CategoryChip({required this.label, this.selected = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: selected ? AppColors.primary : AppColors.divider,
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Text(label, style: TextStyle(
        color: selected ? AppColors.white : AppColors.textSecondary,
        fontSize: 13, fontWeight: FontWeight.w500,
      )),
    );
  }
}

class _ArtistCardPlaceholder extends StatelessWidget {
  const _ArtistCardPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: const Border.fromBorderSide(BorderSide(color: AppColors.divider)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 120,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(AppRadius.lg)),
            ),
            child: const Center(child: Icon(Icons.face_retouching_natural, color: AppColors.primary, size: 40)),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Maquilleuse', style: Theme.of(context).textTheme.labelLarge, overflow: TextOverflow.ellipsis),
              const SizedBox(height: 2),
              Text('Paris', style: Theme.of(context).textTheme.bodySmall),
              const SizedBox(height: 4),
              Row(children: [
                const Icon(Icons.star, color: AppColors.gold, size: 14),
                const SizedBox(width: 2),
                Text('4.9', style: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600)),
              ]),
            ]),
          ),
        ],
      ),
    );
  }
}

class _ArtistRowPlaceholder extends StatelessWidget {
  const _ArtistRowPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: const Border.fromBorderSide(BorderSide(color: AppColors.divider)),
      ),
      child: Row(children: [
        CircleAvatar(radius: 28, backgroundColor: AppColors.primary.withOpacity(0.1),
          child: const Icon(Icons.face_retouching_natural, color: AppColors.primary)),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Maquilleuse Professionnelle', style: Theme.of(context).textTheme.titleMedium, overflow: TextOverflow.ellipsis),
          Text('Paris · 2,3 km', style: Theme.of(context).textTheme.bodySmall),
        ])),
        Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
          Row(children: [
            const Icon(Icons.star, color: AppColors.gold, size: 14),
            const SizedBox(width: 2),
            Text('4.9', style: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600)),
          ]),
          const SizedBox(height: 4),
          Text('dès 80€', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600, fontSize: 13)),
        ]),
      ]),
    );
  }
}
