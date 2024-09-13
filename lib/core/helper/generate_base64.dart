import 'dart:convert';
import 'dart:math';

class GenerateBase64 {
  static String genderateBase64String() {
    var random = Random.secure();
    var bytes = List<int>.generate(10, (_) => random.nextInt(256));
    var base64String = base64Url.encode(bytes);
    return base64String.substring(0, 15);
  }
}
