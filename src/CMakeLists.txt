# The Flutter tooling requires that developers have CMake 3.10 or later
# installed. You should not increase this version, as doing so will cause
# the plugin to fail to compile for some customers of the plugin.
cmake_minimum_required(VERSION 3.10)

project(merged_thread_test_library VERSION 0.0.1 LANGUAGES C)

add_library(merged_thread_test SHARED
  "merged_thread_test.c"
)

set_target_properties(merged_thread_test PROPERTIES
  PUBLIC_HEADER merged_thread_test.h
  OUTPUT_NAME "merged_thread_test"
)

target_compile_definitions(merged_thread_test PUBLIC DART_SHARED_LIB)

if (ANDROID)
  # Support Android 15 16k page size
  target_link_options(merged_thread_test PRIVATE "-Wl,-z,max-page-size=16384")
endif()
