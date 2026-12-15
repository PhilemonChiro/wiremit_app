import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Keeps identity photos on disk, encrypted with AES-256-GCM.
class PhotoStore {
  static const _keyName = 'identity_photo_key';
  static const _storage = FlutterSecureStorage();

  final _folder = Directory('${Directory.systemTemp.path}/identity');

  File _file(String name) => File('${_folder.path}/$name.enc');

  Future<void> save(String name, Uint8List photo) async {
    var key = await _storage.read(key: _keyName);
    if (key == null) {
      final secret = await AesGcm.with256bits().newSecretKey();
      key = base64Encode(await secret.extractBytes());
      await _storage.write(key: _keyName, value: key);
    }
    final encrypted = await encryptPhoto(photo, base64Decode(key));
    await _folder.create(recursive: true);
    await _file(name).writeAsBytes(encrypted);
  }

  Future<Uint8List?> read(String name) async {
    final key = await _storage.read(key: _keyName);
    if (key == null || !await _file(name).exists()) return null;
    return decryptPhoto(await _file(name).readAsBytes(), base64Decode(key));
  }

  Future<void> deleteAll() async {
    await _storage.delete(key: _keyName);
    if (await _folder.exists()) await _folder.delete(recursive: true);
  }
}

Future<Uint8List> encryptPhoto(Uint8List photo, List<int> key) =>
    Isolate.run(() async {
      final box = await AesGcm.with256bits().encrypt(
        photo,
        secretKey: SecretKey(key),
      );
      return box.concatenation();
    });

Future<Uint8List> decryptPhoto(Uint8List data, List<int> key) =>
    Isolate.run(() async {
      final box = SecretBox.fromConcatenation(
        data,
        nonceLength: AesGcm.defaultNonceLength,
        macLength: AesGcm.aesGcmMac.macLength,
      );
      return Uint8List.fromList(
        await AesGcm.with256bits().decrypt(box, secretKey: SecretKey(key)),
      );
    });
