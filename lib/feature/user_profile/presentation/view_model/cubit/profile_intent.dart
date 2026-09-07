import 'package:image_picker/image_picker.dart';

sealed class ProfileIntent {
  const ProfileIntent();
}

class GetUserDataIntent extends ProfileIntent {
  const GetUserDataIntent();
}

class EditProfileIntent extends ProfileIntent {
  final String name;
  final String email;

  final XFile? image;

  const EditProfileIntent({
    required this.name,
    required this.email,
    required this.image,
  });
}

class LogoutIntent extends ProfileIntent {
  const LogoutIntent();
}
