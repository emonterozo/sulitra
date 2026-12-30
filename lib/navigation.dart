import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import 'data/app_state.dart';
import 'data/models.dart';

Future<T?> openPage<T>(BuildContext context, Widget page) {
  return Navigator.of(context).push<T>(MaterialPageRoute<T>(builder: (_) => page));
}

void replacePage(BuildContext context, Widget page) {
  Navigator.of(context).pushReplacement(MaterialPageRoute<void>(builder: (_) => page));
}

void openPageFromHome(BuildContext context, Widget page) {
  Navigator.of(context)
      .pushAndRemoveUntil(MaterialPageRoute<void>(builder: (_) => page), (route) => route.isFirst);
}

void goToTab(BuildContext context, AppTab tab) {
  AppStateScope.read(context).selectTab(tab);
  Navigator.of(context).popUntil((route) => route.isFirst);
}

Future<void> openLink(BuildContext context, Uri uri) async {
  final messenger = ScaffoldMessenger.of(context);
  var opened = false;
  try {
    opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
  } on Exception {
    opened = false;
  }
  if (!opened) {
    messenger.showSnackBar(const SnackBar(content: Text('We could not open this link.')));
  }
}
