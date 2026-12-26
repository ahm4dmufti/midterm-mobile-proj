import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:provider/provider.dart';

import '../app_style.dart';
import '../providers/photo_provider.dart';
import '../widgets/network_photo.dart';

// PhotoDetailsPage: shows the photo that Home asked the API for (by its id):
// the big picture, its name, its likes and its description.
class PhotoDetailsPage extends StatelessWidget {
  const PhotoDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // watch: this page builds again when the photo finishes loading.
    final photoProvider = context.watch<PhotoProvider>();
    final photo = photoProvider.selectedPhoto;

    return Scaffold(
      // The AppBar gives us the Back arrow.
      appBar: AppBar(title: Text('details'.tr())),
      body: photoProvider.isLoadingDetails
          // 1. Loading: the spinner.
          ? const Center(child: CircularProgressIndicator())
          : photo == null
          // 2. Failed: the error message.
          ? Center(child: Text('error_loading'.tr()))
          // 3. Done: the photo.
          : SingleChildScrollView(
              padding: const EdgeInsets.all(appSpacing),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 350,
                    child: NetworkPhoto(url: photo.regularUrl, borderRadius: 12),
                  ),
                  const SizedBox(height: appSpacing),

                  // The name.
                  Text(
                    photo.title,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: appSpacing / 2),

                  // The likes in our main color.
                  Text(
                    '♥ ${photo.likes} ${'likes'.tr()}',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: mainColor,
                    ),
                  ),
                  const SizedBox(height: appSpacing),

                  // The description.
                  Text(
                    'description'.tr(),
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: appSpacing / 2),
                  Text(
                    photo.description.isEmpty
                        ? photo.title
                        : photo.description,
                    style: const TextStyle(fontSize: 16),
                  ),
                ],
              ),
            ),
    );
  }
}
