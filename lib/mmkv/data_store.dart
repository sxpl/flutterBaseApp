import 'package:flutter/material.dart';
import 'package:mmkv/mmkv.dart';

/// 数据存储类，封装MMKV的基本操作
class DataStore {
  DataStore._();

  static final DataStore _instance = DataStore._();

  static DataStore get instance {
    return _instance;
  }

  Future<void> init() async {
    // must wait for MMKV to finish initialization
    final rootDir = await MMKV.initialize();
    debugPrint("rootDir:$rootDir");
  }

  MMKV? _defaultMmkv;
  MMKV? _dynamicMmkv;

  MMKV get defaultMmkv {
    _defaultMmkv ??= MMKV('defaultMmkv');
    return _defaultMmkv!;
  }

  MMKV get dynamicMmkv {
    _dynamicMmkv ??= MMKV('dynamicMmkv');
    return _dynamicMmkv!;
  }

  bool putString(String key, String value, [bool temporary = false]) {
    var mmkv = temporary ? dynamicMmkv : defaultMmkv;
    return mmkv.encodeString(key, value);
  }

  bool putInt(String key, int value, [bool temporary = false]) {
    var mmkv = temporary ? dynamicMmkv : defaultMmkv;
    return mmkv.encodeInt32(key, value);
  }

  bool putLong(String key, int value, [bool temporary = false]) {
    var mmkv = temporary ? dynamicMmkv : defaultMmkv;
    return mmkv.encodeInt(key, value);
  }

  bool putDouble(String key, double value, [bool temporary = false]) {
    var mmkv = temporary ? dynamicMmkv : defaultMmkv;
    return mmkv.encodeDouble(key, value);
  }

  bool putBoolean(String key, bool value, [bool temporary = false]) {
    var mmkv = temporary ? dynamicMmkv : defaultMmkv;
    return mmkv.encodeBool(key, value);
  }

  String getString(String key, {bool temporary = false, String defValue = ''}) {
    var mmkv = temporary ? dynamicMmkv : defaultMmkv;
    return mmkv.decodeString(key) ?? defValue;
  }

  int getInt(String key, {bool temporary = false, int defValue = 0}) {
    var mmkv = temporary ? dynamicMmkv : defaultMmkv;
    return mmkv.decodeInt32(key, defaultValue: defValue);
  }

  int getLong(String key, {bool temporary = false, int defValue = 0}) {
    var mmkv = temporary ? dynamicMmkv : defaultMmkv;
    return mmkv.decodeInt(key, defaultValue: defValue);
  }

  double getDouble(String key, {bool temporary = false, double defValue = 0}) {
    var mmkv = temporary ? dynamicMmkv : defaultMmkv;
    return mmkv.decodeDouble(key, defaultValue: defValue);
  }

  bool getBoolean(String key, {bool temporary = false, bool defValue = false}) {
    var mmkv = temporary ? dynamicMmkv : defaultMmkv;
    return mmkv.decodeBool(key, defaultValue: defValue);
  }

  bool contains(String key, [bool temporary = false]) {
    var mmkv = temporary ? dynamicMmkv : defaultMmkv;
    return mmkv.containsKey(key);
  }

  void remove(String key, [bool temporary = false]) {
    var mmkv = temporary ? dynamicMmkv : defaultMmkv;
    mmkv.removeValue(key);
  }

  void clearAll() {
    dynamicMmkv.clearAll();
    dynamicMmkv.trim();

    defaultMmkv.clearAll();
    defaultMmkv.trim();
  }
}
