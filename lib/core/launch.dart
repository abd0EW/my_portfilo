import 'package:url_launcher/url_launcher.dart';

/// بيفتح اللينك في تاب جديد (ويب) أو في التطبيق المناسب.
Future<void> openUrl(String url) async {
  final uri = Uri.parse(url);
  await launchUrl(uri, mode: LaunchMode.externalApplication);
}
