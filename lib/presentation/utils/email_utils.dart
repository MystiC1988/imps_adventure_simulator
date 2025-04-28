import 'package:imps_adventure_simulator/presentation/utils/snackbars_utils.dart';
import 'package:url_launcher/url_launcher.dart';

class EmailUtils {
  static Future<void> sendEmail({required String subject}) async {
    final Uri emailLaunchUri = Uri(
      scheme: 'mailto',
      path: 'impsimulator@omv88.dev',
      queryParameters: {
        'subject': subject,
        'body': 'Write your message here:',
      },
    );

    try {
      // Add the mode explicitly
      if (!await launchUrl(
        emailLaunchUri,
        mode: LaunchMode.externalApplication, // This line is key
      )) {
        // Show friendly message instead of exception
        SnackbarsUtils.showErrorSnackbar(
            'Error', 'Could not open email application');
      }
    } catch (e) {
      SnackbarsUtils.showErrorSnackbar(
        'Error',
        'An error occurred while trying to send email',
      );
    }
  }
}
