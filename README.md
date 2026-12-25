# Alisnad Replica v2 — Flutter

Arabic RTL Android shopping-demo UI inspired by the public Alisnad website.

## Build
```bash
flutter create . --platforms=android --project-name alisnad_replica
flutter pub get
flutter run
```

## Release APK
```bash
flutter build apk --release
```

## Notes
- Product photos are loaded from publicly visible `img.alisnad.iq` image URLs; internet is required.
- The banners, product cards, category row, navigation, product details, local cart and comparison are demo UI.
- Cart is local only. No checkout, payment, real order, account or stock integration exists.
- This is an independent fan/demo implementation, not an official Alisnad app.
- Exact pixel matching requires the site's current CSS/design tokens, all assets and permission to reuse them. This project reproduces visible structure and sample assets, not a guaranteed pixel-perfect clone.
