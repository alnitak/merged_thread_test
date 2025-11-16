import 'dart:ffi';
import 'dart:io';

import 'package:flutter/foundation.dart';

typedef DartCallbackT = Pointer<NativeFunction<DartCallbackTFunction>>;

typedef DartCallbackTFunction = Void Function(Int32);

class Controller {
  factory Controller() => _instance ??= Controller._();
  static final String _libName = 'merged_thread_test';

  Controller._() {
    /// Initialize lib
    if (Platform.isMacOS || Platform.isIOS) {
      nativeLib = DynamicLibrary.open('$_libName.framework/$_libName');
    }
    if (Platform.isAndroid || Platform.isLinux) {
      nativeLib = DynamicLibrary.open('lib$_libName.so');
    }
    if (Platform.isWindows) {
      nativeLib = DynamicLibrary.open('$_libName.dll');
    }
    bindingsFFI = FlutterFfi.fromLookup(nativeLib.lookup);
  }

  static Controller? _instance;

  late DynamicLibrary nativeLib;

  late final FlutterFfi bindingsFFI;
}

class FlutterFfi {
  /// Holds the symbol lookup function.
  final Pointer<T> Function<T extends NativeType>(String symbolName) _lookup;

  /// The symbols are looked up in [dynamicLibrary].
  // ignore: sort_constructors_first
  FlutterFfi(DynamicLibrary dynamicLibrary)
    : _lookup = dynamicLibrary.lookup;

  /// The symbols are looked up with [lookup].
  // ignore: sort_constructors_first
  FlutterFfi.fromLookup(
    Pointer<T> Function<T extends NativeType>(String symbolName) lookup,
  ) : _lookup = lookup;


  /// The function called from C.
  void _callback(int value) {
    debugPrint('callback: $value');
  }


  /// Set the Dart event callbacks
  Future<void> setDartEventCallbacks() async {
    // Create a NativeCallable for the Dart functions
    final nativeCallable = NativeCallable<DartCallbackTFunction>.listener(
      _callback,
    );

    _setDartEventCallback(nativeCallable.nativeFunction);
  }

  late final _setDartEventCallbackPtr =
      _lookup<NativeFunction<Void Function(DartCallbackT)>>(
        'setDartEventCallback',
      );
  late final _setDartEventCallback = _setDartEventCallbackPtr
      .asFunction<void Function(DartCallbackT)>();



  /// Call the C function that calls the Dart callback
  void callCallback() => _callCallback();

  late final _callCallbackPtr = _lookup<NativeFunction<Void Function()>>(
    'callCallback',
  );
  late final _callCallback = _callCallbackPtr.asFunction<void Function()>();



  /// Reset the native pointer to the callback
  void init() => _init();

  late final _initPtr = _lookup<NativeFunction<Void Function()>>('init');
  late final _init = _initPtr.asFunction<void Function()>();
}
