import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'package:injectable/injectable.dart';

@injectable
class CloudinaryService {
  final Dio _dio;

  CloudinaryService(this._dio);

  static const String _cloudName = 'kwcw55so';
  static const String _uploadPreset = 'qahwa_upload';

  Future<String> uploadImage(XFile image) async {
    final url = 'https://api.cloudinary.com/v1_1/$_cloudName/image/upload';

    final formData = FormData.fromMap({
      'upload_preset': _uploadPreset,
      'file': await MultipartFile.fromFile(image.path, filename: image.name),
    });

    final response = await _dio.post(url, data: formData);

    final imageUrl = response.data['secure_url'];

    if (imageUrl == null) {
      throw Exception('Image upload failed');
    }

    return imageUrl;
  }
}
