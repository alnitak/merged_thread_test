# merged_thread_test

Testing a Flutter FFI plugin on Flutter 3.35.7 compared to Flutter 3.38.1 to point out the https://github.com/flutter/flutter/issues/178548 issue which breaks somehow the use of Hot Reload using `flutter_soloud` plugin in [this](https://github.com/alnitak/flutter_soloud/issues/369) issue.


A `NativeCallable` is used to tell the C library to call a Dart `void` function.

For the test, the native pointer to the callback is not reset: the `Controller().bindingsFFI.init()` function is not called as a first thing to do. A crash will occur on Flutter 3.38.1 and not on Flutter 3.35.7.


**How to test:**


Run using Flutter 3.35.7:
```
fvm use 3.35.7
fvm flutter run
```
Press `R` to Hot Restart. No crash.


Run using Flutter 3.38.1
```
fvm use 3.38.1
fvm flutter run
```
Press `R` to Hot Restart. Crash.

