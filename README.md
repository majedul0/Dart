# Dart Assignment Solutions

This workspace contains solutions for 3 Dart programming questions.

## Prerequisites

- Dart SDK installed
- Recommended: add Dart to PATH

Check Dart:

```bash
dart --version
```

If `dart` is not in PATH on your machine, use:

```bash
/usr/lib/dart/bin/dart --version
```

## Files

- `question1_palindrome.dart` - Palindrome checker + longest palindromic substring
- `question2_shopping_cart.dart` - OOP shopping cart with inheritance and polymorphism
- `question3_weather.dart` - Async weather fetcher using `Future` and `Stream`

## Run the Solutions

From this folder (`/home/kali/Dart`):

```bash
/usr/lib/dart/bin/dart question1_palindrome.dart
/usr/lib/dart/bin/dart question2_shopping_cart.dart
/usr/lib/dart/bin/dart question3_weather.dart
```

Or, if `dart` is in your PATH:

```bash
dart question1_palindrome.dart
dart question2_shopping_cart.dart
dart question3_weather.dart
```

## Notes

- Weather output uses random values, so results change each run.
- The weather stream emits 5 updates and then closes.
