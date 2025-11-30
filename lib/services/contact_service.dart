import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:permission_handler/permission_handler.dart';

class ContactService {
  Future<bool> requestContactPermission() async {
    PermissionStatus permission = await Permission.contacts.status;
    if (permission != PermissionStatus.granted) {
      permission = await Permission.contacts.request();
      return permission == PermissionStatus.granted;
    }
    return true;
  }

  Future<List<Contact>> getContacts() async {
    if (await requestContactPermission()) {
      return await FlutterContacts.getContacts(
        withProperties: true,
        withPhoto: false,
      );
    }
    return [];
  }
}