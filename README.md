# vidhi_core

Shared core UI components, theme, authentication screens, configurable map location picker, and API client for Vidhi Flutter applications.

Maintained by **Abhishek Jaiswal** ([@1rn19cs003](https://github.com/1rn19cs003)).

## Features

- **Theme & Atoms:** `VidhiTheme`, `VidhiColors`, `VidhiButton`, `VidhiCard`, `VidhiBadge`, `VidhiDropdown`, `VidhiSettingTile`, `VidhiSkeletonList`, `VidhiStateView`, `VidhiAvatarButton`.
- **Auth & Onboarding:** `VidhiSplashScreen`, `OtpLoginScreen` (configurable language selector & consent toggle), `TermsConsentScreen`.
- **Location:** `VidhiMapPickerSheet` (`showVidhiMapPickerSheet`) with optional search, quick area chips, and current location button.
- **Ritual Booking Components:** `VidhiPujaHeroHeader`, `VidhiMuhuratSlotSelector`, `VidhiSamagriChecklistCard`, `VidhiSankalpCard`.
- **Networking:** `VidhiApiClient` with JWT, language, and preference persistence.

## Installation

```yaml
dependencies:
  vidhi_core: ^1.0.2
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
