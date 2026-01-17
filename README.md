# Maryam Portfolio

A minimal Flutter portfolio app scaffold to showcase Maryam's profile and transcripts.

How to use

1. Install Flutter and ensure `flutter` is on your PATH.
2. Put JPEG transcripts into `assets/transcripts/`.
3. Update the `transcriptAssets` list in `lib/main.dart` with the filenames you added.
4. Run:

```bash
flutter pub get
flutter run -d chrome
```

Notes

- Assets are declared in `pubspec.yaml` under `flutter.assets`.
- This scaffold is intentionally minimal — tell me if you want a photo upload, PDF export, print-friendly view, or nicer styling.
