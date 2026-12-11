import 'package:flutter/foundation.dart';

void main() {
  if (kDebugMode) {
    print('Analysis Lints Package Example');
    print('==============================');
    print('');
    print('This package provides unified analysis rules for Flutter and Dart projects.');
    print('It includes comprehensive linting rules to maintain code quality and consistency.');
    print('');
    print('To use this package in your project:');
    print('1. Add it to your pubspec.yaml dependencies');
    print('2. Add "include: package:analysis_lints/analysis_options.yaml" to analysis_options.yaml');
    print('3. Run "dart fix --apply", then "dart analyze"');
    print('');
    print('Example completed successfully!');
  }
}
