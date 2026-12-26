import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';

import '../app_style.dart';
import '../providers/photo_provider.dart';
import '../providers/vibe_provider.dart';
import '../widgets/photo_card.dart';
import '../widgets/vibe_banner.dart';
import 'photo_details_page.dart';
import 'settings_page.dart';
import 'vibe_page.dart';

// HomePage: the vintage photos from the Unsplash API in a grid with 2 columns,
// with the "Find your vibe" banner on top.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Starts a new vibe game and opens the Vibe page.
  void openVibe(BuildContext context) {
    context.read<VibeProvider>().startQuiz();
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const VibePage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('app_name'.tr()),
        actions: [
          IconButton(
            icon: const Icon(Icons.tune),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsPage()),
              );
            },
          ),
        ],
      ),
      // Consumer builds this part again every time PhotoProvider calls notifyListeners().
      body: Consumer<PhotoProvider>(
        builder: (context, photoProvider, child) {
          // 1. Still loading: the spinner.
          if (photoProvider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          // 2. Loading failed: the error message.
          if (photoProvider.errorMessage != null) {
            return Center(child: Text(photoProvider.errorMessage!.tr()));
          }

          // 3. The page. CustomScrollView lets the banner, the heading and
          // the grid scroll together as one list. Each part is a "sliver".
          return CustomScrollView(
            slivers: [
              // The banner and the heading.
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(
                  appSpacing,
                  appSpacing / 2,
                  appSpacing,
                  appSpacing,
                ),
                sliver: SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      VibeBanner(onTap: () => openVibe(context)),
                      const SizedBox(height: appSpacing * 1.5),
                      Text(
                        'vintage_picks'.tr(),
                        style: theme.textTheme.headlineSmall,
                      ),
                    ],
                  ),
                ),
              ),

              // The grid: one PhotoCard for each photo.
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(
                  appSpacing,
                  0,
                  appSpacing,
                  appSpacing,
                ),
                sliver: SliverGrid.builder(
                  itemCount: photoProvider.photos.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: appSpacing,
                    mainAxisSpacing: appSpacing,
                    childAspectRatio: 0.72,
                  ),
                  itemBuilder: (context, index) {
                    final photo = photoProvider.photos[index];
                    return PhotoCard(
                          photo: photo,
                          // Tapping a card loads THAT photo by its id, then opens its page.
                          onTap: () {
                            photoProvider.loadPhotoById(photo.id);
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const PhotoDetailsPage(),
                              ),
                            );
                          },
                        )
                        // Each card fades in and slides up, a little after the one before.
                        .animate()
                        .fadeIn(delay: (index % 6 * 60).ms)
                        .slideY(begin: 0.15);
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
