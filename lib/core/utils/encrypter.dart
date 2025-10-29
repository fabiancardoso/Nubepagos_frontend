import 'dart:convert';
import 'dart:typed_data';
import 'dart:math';
import 'package:pointycastle/export.dart';

/// Clase que maneja AES-GCM con nonce aleatorio
class Encrypter {
    static const int _tagBits = 128; // 16 bytes
  static const int _nonceSize = 12; 
  /// Genera una clave secreta de 24 bytes (igual que en tu código Go)
  static String generateSecretKey() {
    final secureRandom = Random.secure();
    final keyBytes = List<int>.generate(24, (_) => secureRandom.nextInt(256));
    return base64Encode(keyBytes);
  }

  /// Encripta un texto con AES-GCM
  static String AESEncrypt(String plainText, String secretKey) {
    final keyBytes = utf8.encode(secretKey);
    final key = KeyParameter(Uint8List.fromList(keyBytes));

    // Crear AES
    final aes = AESEngine();

    // Inicializar GCM
    final gcm = GCMBlockCipher(aes)..init(true, AEADParameters(key, _tagBits, Uint8List(_nonceSize), Uint8List(0)));

    // Generar nonce aleatorio
    final nonce = Uint8List(_nonceSize);
    final rnd = Random.secure();
    for (int i = 0; i < nonce.length; i++) {
      nonce[i] = rnd.nextInt(256);
    }

    // Re-inicializar GCM con el nonce real
    gcm.init(true, AEADParameters(key, _tagBits, nonce, Uint8List(0)));

    // Convertir texto a bytes
    final input = Uint8List.fromList(utf8.encode(plainText));

    // Encriptar (PointyCastle devuelve cipher + tag)
    final cipherText = gcm.process(input);

    // Concatenar nonce + cipherText+tag (igual que Go)
    final output = Uint8List(nonce.length + cipherText.length)
      ..setRange(0, nonce.length, nonce)
      ..setRange(nonce.length, nonce.length + cipherText.length, cipherText);

    // Convertir a Base64
    return base64Encode(output);
  }

  /// Desencripta un texto con AES-GCM
  static String AESDecrypt(String encryptedBase64, String secretKey) {
     // Go espera la clave como []byte, es decir, bytes "crudos"
    // Si tu clave la tenés en base64 (como string), hay que decodificar:
    final keyBytes = utf8.encode(secretKey); // usar así si pasaste string plano
    // final keyBytes = base64Decode(secretKey); // usar así si guardaste la clave en base64

    final data = base64Decode(encryptedBase64);

    final nonceSize = 12; // en Go AES-GCM usa 12 bytes de nonce
    final nonce = data.sublist(0, nonceSize);
    final cipherText = data.sublist(nonceSize);

    final gcm = GCMBlockCipher(AESEngine())
      ..init(false, AEADParameters(KeyParameter(Uint8List.fromList(keyBytes)), 128, nonce, Uint8List(0)));

    final decrypted = gcm.process(cipherText);
    return utf8.decode(decrypted);
  }
}


// import 'dart:convert';
// import 'package:encrypt/encrypt.dart' as encrypt;

// class Encrypter {

//   static String AESEncrypt(String plainText, String secretKey) {
//     final key = encrypt.Key.fromUtf8(secretKey.padRight(32).substring(0, 32));
//     final iv = encrypt.IV.fromLength(24); 

//     final encrypter = encrypt.Encrypter(encrypt.AES(key));
//     final encrypted = encrypter.encrypt(plainText, iv: iv);

//     return encrypted.base64;
//   }

//   static String AESDecrypt(String encryptedText, String secretKey) {
//     final key = encrypt.Key.fromUtf8(secretKey.padRight(32).substring(0, 32));
//     final iv = encrypt.IV.fromLength(24);

//     final encrypter = encrypt.Encrypter(encrypt.AES(key));
//     final decrypted =
//         encrypter.decrypt(encrypt.Encrypted.fromBase64(encryptedText), iv: iv);

//     return decrypted;
//   }
// }
