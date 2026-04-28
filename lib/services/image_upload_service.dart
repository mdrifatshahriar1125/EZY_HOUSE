import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class ImageUploadService {
  // TODO: Paste your ImgBB API Key here
  static const String _imgbbApiKey = 'f475961a4c2c6afeb411e72284e822bd';
  static const String _uploadUrl = 'https://api.imgbb.com/1/upload';

  /// Uploads an image file to ImgBB and returns the live image URL.
  static Future<String?> uploadImage(File imageFile) async {
    try {
      final bytes = await imageFile.readAsBytes();
      final base64Image = base64Encode(bytes);

      final response = await http.post(
        Uri.parse('$_uploadUrl?key=$_imgbbApiKey'),
        body: {
          'image': base64Image,
        },
      );

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        if (jsonResponse['success'] == true) {
          // Returns the live URL of the uploaded image
          return jsonResponse['data']['url'];
        }
      }
      return imageFile.path;
    } catch (e) {
      print('Error uploading image to ImgBB: $e');
      return imageFile.path;
    }
  }
}
