import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:provider/provider.dart';

import '../app_style.dart';
import '../providers/photo_provider.dart';
import '../providers/vibe_provider.dart';
import '../widgets/photo_card.dart';
import 'photo_details_page.dart';
import 'settings_page.dart';
import 'vibe_page.dart';

// HomePage: shows the photos from the Unsplash API in a grid with 2 columns.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('app_name'.tr()),
        actions: [
          // Opens the Vibe page (and starts a new vibe game).
          IconButton(
            icon: const Icon(Icons.auto_awesome),
            onPressed: () {
              context.read<VibeProvider>().startQuiz();
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const VibePage()),
              );
            },
          ),
          // Opens the Settings page.
          IconButton(
            icon: const Icon(Icons.settings),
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

          // 3. The grid. GridView.builder builds one card for each photo.
          return GridView.builder(
            padding: const EdgeInsets.all(appSpacing),
            itemCount: photoProvider.photos.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: appSpacing,
              mainAxisSpacing: appSpacing,
              childAspectRatio: 0.75,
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
              );
            },
          );
        },
      ),
    );
  }
}
