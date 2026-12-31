# vidhi_core

Shared core UI components, theme, authentication screens, configurable map location picker, and API client for Vidhi Flutter applications.

Maintained by **Abhishek Jaiswal** ([@1rn19cs003](https://github.com/1rn19cs003)).

## Features

- **Theme & Atoms:** `VidhiTheme`, `VidhiColors`, `VidhiButton`, `VidhiCard`, `VidhiBadge`, `VidhiDropdown`, `VidhiSettingTile`, `VidhiSkeletonList`, `VidhiStateView`, `VidhiAvatarButton`.
- **Auth & Onboarding:** `VidhiSplashScreen`, `OtpLoginScreen` (configurable language selector & consent toggle; codes from our server or from Google Firebase), `TermsConsentScreen`.
- **Location:** `VidhiMapPickerSheet` (`showVidhiMapPickerSheet`) with optional search, quick area chips, and current location button.
- **Ritual Booking Components:** `VidhiPujaHeroHeader`, `VidhiMuhuratSlotSelector`, `VidhiSamagriChecklistCard`, `VidhiSankalpCard`.
- **Pandit photo:** `VidhiPanditAvatar` with a star rating badge.
- **Languages:** English, Hindi and Kannada through `tr(...)` and `vidhiLanguage`.
- **Networking:** `VidhiApiClient` with JWT, language, and preference persistence.

## Installation

```yaml
dependencies:
  vidhi_core: ^1.8.0
```

## Example

```dart
import 'package:vidhi_core/vidhi_core.dart';

final result = await showVidhiMapPickerSheet(
  context,
  enableCurrentLocation: true,
  enableSearch: true,
);
```

## Languages

`tr` takes the English text and returns it in the chosen language. Wrap the app once so a switch shows everywhere:

```dart
ValueListenableBuilder(
  valueListenable: vidhiLanguage,
  builder: (context, language, _) => MaterialApp(
    locale: Locale(language),
    home: Text(tr('My Profile')),
  ),
);

await api.setLanguage('kn'); // en, hi or kn
```

New texts go in `lib/src/i18n/` with a Hindi and a Kannada version. A test fails if one is missing.

## Release

Raise the version in `pubspec.yaml`, add it to `CHANGELOG.md` and push to `main`. Then push a tag with the same number, and GitHub Actions tests and publishes it:

```
git tag v1.4.1
git push origin v1.4.1
```
