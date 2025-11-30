import 'package:url_launcher/url_launcher.dart';

class ReminderService {
  Future<void> sendEmailReminder({
    required String recipientEmail,
    required String subject,
    required String body,
  }) async {
    final Uri emailLaunchUri = Uri(
      scheme: 'mailto',
      path: recipientEmail,
      query: _encodeQueryParameters(<String, String>{
        'subject': subject,
        'body': body,
      }),
    );

    await launchUrl(emailLaunchUri);
  }

  Future<void> sendWhatsAppReminder({
    required String phoneNumber,
    required String message,
  }) async {
    // WhatsApp URL scheme for Android/iOS
    final Uri whatsappLaunchUri = Uri.parse("whatsapp://send?phone=$phoneNumber&text=${Uri.encodeComponent(message)}");

    await launchUrl(whatsappLaunchUri);
  }

  Future<void> sendSmsReminder({
    required String phoneNumber,
    required String message,
  }) async {
    final Uri smsLaunchUri = Uri(
      scheme: 'sms',
      path: phoneNumber,
      queryParameters: <String, String>{
        'body': message,
      },
    );

    await launchUrl(smsLaunchUri);
  }

  String? _encodeQueryParameters(Map<String, String> params) {
    return params.entries
        .map((MapEntry<String, String> e) =>
            '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}')
        .join('&');
  }
}
