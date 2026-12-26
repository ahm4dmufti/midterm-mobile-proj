import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:provider/provider.dart';

import '../app_style.dart';
import '../providers/photo_provider.dart';
import '../widgets/network_photo.dart';

// PhotoDetailsPage: shows the photo that Home asked the API for (by its id):
// a big picture at the top, then its name, its likes and its description.
class PhotoDetailsPage extends StatelessWidget {
  const PhotoDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    // watch: this page builds again when the photo finishes loading.
    final photoProvider = context.watch<PhotoProvider>();
    final photo = photoProvider.selectedPhoto;

    return Scaffold(
      // The app bar floats on top of the picture.
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        // The back arrow inside a round button, so it is easy to see on any photo.
        leading: Padding(
          padding: const EdgeInsets.all(8),
          child: IconButton.filledTonal(
            icon: const BackButtonIcon(),
            onPressed: () => Navigator.pop(context),
          ),
        ),
      ),
      body: photoProvider.isLoadingDetails
          // 1. Loading: the spinner.
          ? const Center(child: CircularProgressIndicator())
          : photo == null
          // 2. Failed: the error message.
          ? Center(child: Text('error_loading'.tr()))
          // 3. Done: the photo.
          : SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // The big picture, with round corners only at the bottom.
                  SizedBox(
                    height: 440,
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        bottom: Radius.circular(32),
                      ),
                      child: NetworkPhoto(url: photo.regularUrl),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(appSpacing * 1.5),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // The name in the serif font.
                        Text(photo.title, style: theme.textTheme.headlineSmall),
                        const SizedBox(height: appSpacing),

                        // The likes in a small terracotta pill.
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: colors.primary,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '♥  ${photo.likes} ${'likes'.tr()}',
                            style: TextStyle(
                              color: colors.onPrimary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(height: appSpacing * 1.5),

                        // The description.
                        Text(
                          'description'.tr(),
                          style: theme.textTheme.titleLarge,
                        ),
                        const SizedBox(height: appSpacing / 2),
                        Text(
                          photo.description.isEmpty
                              ? photo.title
                              : photo.description,
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: colors.onSurfaceVariant,
                            height: 1.6,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
