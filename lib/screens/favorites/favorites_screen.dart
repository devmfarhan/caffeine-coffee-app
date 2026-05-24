import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../providers/favorite_provider.dart';
import '../../providers/coffee_provider.dart';
import '../../core/constants/colors.dart';
import '../../widgets/coffee_card.dart';
import '../details/details_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: const Text('Favourites'),
        backgroundColor: AppColors.cream,
        foregroundColor: AppColors.primary,
        elevation: 0,
        automaticallyImplyLeading: false,
        titleTextStyle: GoogleFonts.fraunces(
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: AppColors.primary,
        ),
      ),
      body: Consumer2<FavoriteProvider, CoffeeProvider>(
        builder: (_, favProvider, coffeeProvider, __) {
          // Use allCoffees (not filtered by category) so favourites
          // always show regardless of the selected category on Home.
          final favs = coffeeProvider.allCoffees
              .where((c) => favProvider.isFavorite(c.id))
              .toList();

          if (favs.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.favorite_border,
                    size: 72,
                    color: AppColors.muted,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No favourites yet',
                    style: GoogleFonts.fraunces(
                      fontSize: 22,
                      color: AppColors.mutedForeground,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Tap the ❤️ on any item to save it',
                    style: GoogleFonts.dmSans(
                      color: AppColors.mutedForeground,
                    ),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: favs.length,
            itemBuilder: (_, i) {
              return TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 1),
                duration: Duration(milliseconds: 250 + i * 60),
                curve: Curves.easeOut,
                builder: (_, value, child) => Opacity(
                  opacity: value,
                  child: Transform.translate(
                    offset: Offset(0, 20 * (1 - value)),
                    child: child,
                  ),
                ),
                child: CoffeeCard(
                  coffee: favs[i],
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DetailsScreen(coffee: favs[i]),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}