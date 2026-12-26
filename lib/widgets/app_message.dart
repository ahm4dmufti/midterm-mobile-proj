import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

// showAppMessage: shows a short message at the bottom of the screen (a SnackBar).
// "key" is a translation key, for example 'error_wrong_login'.
// We use it on Login and Sign up to show errors.
void showAppMessage(BuildContext context, String key) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(key.tr())));
}
