// ignore_for_file: use_build_context_synchronously

import 'dart:io';
import 'package:encrypter/packagemng.dart';
import 'package:encrypt/encrypt.dart' as crypt;
import 'package:cryptography/cryptography.dart';
import 'package:path/path.dart' as pa;

class FileOperations {
  String? encryptionKey;
  // final Uint8List? data;
  final String? filePath;
  String? end;
  String? crypted;
  static const int chunkSize = 1024 * 256;
  static String encryptKeyOld = 'K7s4RpW1x3nZy2vU6qL8oH9gX2tB5aF7';
  late Directory cache;
  String? name;

  FileOperations({
    this.encryptionKey,
    // this.data,
    this.filePath,
    this.end,
    this.crypted,
    this.name,
  }) {
    loadData();
  }

  factory FileOperations.fromJsonS(String data) {
    Map<String, dynamic> d = jsonDecode(data);
    return FileOperations(
      encryptionKey: d["enKey"],
      filePath: d["filePath"],
      end: d["end"],
      crypted: d["crypted"],
      name: d["name"],
    );
  }

  @override
  String toString() {
    return jsonEncode({
      "enKey": encryptionKey,
      "filePath": filePath,
      "end": end,
      "crypted": crypted,
      "name": name,
    });
  }

  Future<void> loadData() async {
    cache = await getTemporaryDirectory();
  }

  Future<FileOperations> fromData(Uint8List data, String name) async {
    await loadData();
    final s = await _writeCache(name, bytes: data);
    return FileOperations(filePath: s, end: pa.extension(name), name: name);
  }

  //ISolated Functions
  Future<(FileOperations?, String?)> encryptData(
    RootIsolateToken? token, [
    bool isBack = false,
    IsolationManager? ins,
  ]) async {
    try {
      dynamic data;
      if (token != null) {
        final instance = ins ?? IsolationManager();
        data = await instance.run(
          operation: (_) => _encryptData(isBack),
          data: null,
          token: token,
        );
      } else {
        data = await _encryptData(isBack);
      }
      if (data is FileOperations) {
        return (data, null);
      } else if (data is String) {
        return (null, data);
      }
      return (null, "Encrypton Failed");
    } catch (e) {
      debugPrint('Error $e');
      return (null, "Error : $e");
    }
  }

  Future<(FileOperations?, String?)> decryptData(
    String secureKey,
    RootIsolateToken? token, {
    bool isOld = false,
    bool isBack = false,
    IsolationManager? ins,
  }) async {
    try {
      dynamic data;
      if (token != null) {
        final instance = ins ?? IsolationManager();
        data = await instance.run(
          operation: isOld ? _decryptDataOld : _decryptData,
          data: [secureKey, isBack],
          token: token,
        );
      } else {
        data = await (isOld
            ? _decryptDataOld([secureKey, isBack])
            : _decryptData([secureKey, isBack]));
      }
      if (data is FileOperations) {
        return (data, null);
      } else if (data is String) {
        return (null, data);
      }
      return (null, "Encrypton Failed");
    } catch (e) {
      debugPrint('Error $e');
      return (null, "Error : $e");
    }
  }

  // cache ops
  //encapsulated withing encrypt and decrypt
  Future<String> _writeCache(
    String name, {
    String? data,
    Uint8List? bytes,
  }) async {
    assert(data != null || bytes != null, "Both cant be null");
    try {
      final file = File('${cache.path}/$name');
      final availability = await file.exists();
      if (!availability) {
        await file.create(recursive: true);
      }
      if (data != null) await file.writeAsString(data);
      if (bytes != null) await file.writeAsBytes(bytes);
      return file.path;
    } catch (e) {
      throw Exception('Caching Failed $e');
    }
  }

  Future<Uint8List> _readCache(String path) async {
    try {
      final file = File(path);
      final data = await file.readAsBytes();
      return data;
    } catch (e) {
      throw Exception('Caching Failed $e');
    }
  }

  //real Functions
  Future<dynamic> _encryptData(bool isback) async {
    try {
      if (isback) showNotification(true, 0);

      final salt = _generateRandomBytes(16);
      final iv = _generateRandomBytes(12);

      if (isback) showNotification(true, 5);

      final secretKey = await _getKey(encryptionKey!, salt);
      final algorithm = AesGcm.with256bits();

      if (isback) showNotification(true, 10);

      final encrypted = await algorithm.encrypt(
        await _getData(),
        secretKey: secretKey,
        nonce: iv,
      );

      if (isback) showNotification(true, 80);

      final metadata = {"name": name?.split(".").firstOrNull, "end": end};
      final headerBytes = utf8.encode(jsonEncode(metadata));
      final hlen = headerBytes.length;
      if (hlen > 255) {
        return "File metadata is Long Rename the file and Try Again";
      }
      if (isback) showNotification(true, 90);

      // Combine salt + iv + ciphertext + tag
      final combinedLength =
          1 +
          hlen +
          salt.length +
          iv.length +
          encrypted.cipherText.length +
          encrypted.mac.bytes.length;
      final result = Uint8List(combinedLength);
      int st = 0;
      int en = 1;
      result.setRange(st, en, [hlen]);
      st += 1;
      en += hlen;
      result.setRange(st, en, headerBytes);
      st += hlen;
      en += salt.length;
      result.setRange(st, en, salt);
      st += salt.length;
      en += iv.length;
      result.setRange(st, en, iv);
      st += iv.length;
      en += encrypted.cipherText.length;
      result.setRange(st, en, encrypted.cipherText);
      st += encrypted.cipherText.length;
      en += encrypted.mac.bytes.length;
      result.setRange(st, en, encrypted.mac.bytes);

      if (isback) showNotification(true, 100);

      return FileOperations(
        crypted: await _writeCache(bytes: result, '${name ?? "Encrypted"}.enc'),
        end: ".enc",
        name: name ?? "Encrypted",
      );
    } catch (e) {
      debugPrint('Error $e');
      throw Exception('Encryption Failed $e');
    }
  }

  Future<dynamic> _decryptData(dynamic input) async {
    try {
      final isBack = input[1];

      if (isBack) showNotification(false, 0);

      final encryptedData = await _getData();
      if (encryptedData.length < 28) {
        return "Invalid encrypted data. File is too short.";
      }
      final len = encryptedData.sublist(0, 1);
      final meta = encryptedData.sublist(1, len.first + 1);
      final metLen = 1 + meta.length;
      final salt = encryptedData.sublist(metLen, 16 + metLen);
      final iv = encryptedData.sublist(16 + metLen, 28 + metLen);
      final content = encryptedData.sublist(28 + metLen);

      if (isBack) showNotification(false, 10);

      // In AES-GCM: last 16 bytes are the authentication tag (MAC)
      if (content.length < 16) {
        return "Invalid encrypted content. Missing MAC.";
      }

      final cipherText = content.sublist(0, content.length - 16);
      final tag = content.sublist(content.length - 16);

      final secretKey = await _getKey(encryptionKey ?? input[0], salt);
      final algorithm = AesGcm.with256bits();

      if (isBack) showNotification(false, 20);

      final decrypted = await algorithm.decrypt(
        SecretBox(cipherText, nonce: iv, mac: Mac(tag)),
        secretKey: secretKey,
      );

      if (isBack) showNotification(false, 80);

      final d = Uint8List.fromList(decrypted);
      final metaMap = jsonDecode(utf8.decode(meta));
      end = metaMap["end"];
      name = metaMap["name"];

      if (isBack) showNotification(false, 100);

      return FileOperations(
        crypted: await _writeCache(
          bytes: d,
          "${name ?? "Decrypted"}${end ?? ".txt"}",
        ),
        end: end ?? ".txt",
        name: name ?? "Decrypted",
      );
    } on SecretBoxAuthenticationError catch (_) {
      return "Password is Wrong";
    } on SecretBoxPaddingError catch (_) {
      return "Password is Wrong";
    } catch (e) {
      debugPrint('Error Decrypt $e');
      throw Exception('Decryption Failed $e');
    }
  }

  Future<SecretKey> _getKey(String password, Uint8List salt) async {
    final pbkdf2 = Pbkdf2(
      macAlgorithm: Hmac.sha256(),
      iterations: 100000,
      bits: 256,
    );

    final passwordBytes = utf8.encode(password);

    final secretKey = await pbkdf2.deriveKey(
      secretKey: SecretKey(passwordBytes),
      nonce: salt,
    );

    return secretKey;
  }

  Uint8List _generateRandomBytes(int length) {
    final rand = Random.secure();
    return Uint8List.fromList(List.generate(length, (_) => rand.nextInt(256)));
  }

  ///old function for decryption old data
  Future<dynamic> _decryptDataOld(dynamic input) async {
    try {
      final isBack = input[1];
      if (isBack) showNotification(false, 0);

      loadData();
      final secureKey = input[0];
      final decodedString = utf8.decode(await _getData());
      final decodedMap = jsonDecode(decodedString);
      String decodedData = decodedMap["data"];
      end = decodedMap["type"];

      if (isBack) showNotification(false, 10);

      final key = crypt.Key.fromUtf8(encryptKeyOld);
      final encrypter = crypt.Encrypter(crypt.AES(key));
      final iv = crypt.IV.fromBase64(secureKey);

      final chunks = decodedData.split(',,');
      final List<int> decryptedData = [];

      if (isBack) showNotification(false, 20);

      // Decrypt each chunk
      int i = 0;
      for (String encryptedChunk in chunks) {
        if (isBack) {
          showNotification(false, 20 + (80 / chunks.length * i).round());
        }
        final encrypted = crypt.Encrypted.fromBase64(encryptedChunk);
        final decryptedChunk = encrypter
            .decryptBytes(encrypted, iv: iv)
            .toList();
        decryptedData.addAll(decryptedChunk);
        i++;
        await Future.delayed(const Duration(milliseconds: 500));
      }

      if (isBack) showNotification(false, 100);
      return FileOperations(
        crypted: await _writeCache(
          bytes: Uint8List.fromList(decryptedData),
          "Decrypted File${end ?? ".txt"}",
        ),
        end: end ?? ".txt",
        name: "Decrypted File",
      );
    } on SecretBoxAuthenticationError catch (_) {
      return "Password is Wrong";
    } on SecretBoxPaddingError catch (_) {
      return "Password is Wrong";
    } catch (e) {
      debugPrint('Error Decrypt $e');
      throw Exception('Decryption Failed $e');
    }
  }

  //deleting directory
  Future<void> deleteCache() async {
    try {
      final list = cache.list(recursive: true);
      await for (var element in list) {
        if (await element.exists()) {
          element.delete(recursive: true);
        }
      }
    } catch (e) {
      debugPrint("cache Clearing Failed $e");
    }
  }

  //download and share
  Future<void> download(bool isEncrypted) async {
    await showOverlay(() async {
      final output = await _readCache(crypted!);
      downloadFile(
        output,
        "${name ?? (isEncrypted ? "Encrypted File" : "Decrypted File")}${isEncrypted ? ".enc" : end ?? ".txt"}",
      );
    }, text: "Downloading File");
  }

  Future<void> share(bool isEncrypted) async {
    return await showOverlay(() async {
      try {
        shareFile(
          crypted!,
          "${name ?? (isEncrypted ? "Encrypted File" : "Decrypted File")}${isEncrypted ? ".enc" : end ?? ".txt"}",
        );
      } catch (e) {
        debugPrint('Error $e');
        rethrow;
      }
    }, text: "Sharing File");
  }

  //reads the key for old version support
  static Future<String?> readKeyOld() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        allowMultiple: false,
        type: FileType.custom,
        allowedExtensions: ['txt'],
      );
      String? path = result?.files.single.path;
      if (path != null) {
        File file = File(path);
        return file.readAsString();
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }

  Future<Uint8List> _getData() async {
    return await _readCache(filePath!);
  }

  void showNotification(bool isEncrypt, int progress) {
    NotificationManager.showNotification(
      id: 0004,
      title: "${isEncrypt ? "En" : "De"}crypting Data",
      androidDetails: NotificationManager.getNotification(
        false,
        progress: progress,
        once: true,
      ),
    );
  }
}
