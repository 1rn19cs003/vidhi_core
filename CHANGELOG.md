## 1.8.0

* **Sign-in**: Google Firebase can send the sign-in code when the server asks for it. Pass `firebaseApp` to `OtpLoginScreen`; the server gives the Firebase settings, so no `google-services.json` is needed in the app. Without `firebaseApp` nothing changes.
* **Sign-in**: On Android phones that read the SMS themselves, nobody has to type the code.
* **Sign-in**: Added `VidhiPhoneVerifier`, to use another service or a fake one in tests.

## 1.7.1

* **Fix**: The notification and reminder switches are no longer marked as deprecated, because the mark made `flutter analyze` fail in apps that still use them. They will go away in 2.0.0.

## 1.7.0

* **Messages**: Added `VidhiMessagesButton`, a bell with a dot for unseen messages, and `VidhiMessagesScreen`, the list of everything Vidhi told the person.
* **Support**: Added `vidhiSupport`, `VidhiSupportButtons` and `VidhiSupportCard`: call, WhatsApp or email, as set on the server. Nothing is shown until a contact is set.
* **Sign-in**: `VidhiApiClient.onSignedOut` is called when the server no longer accepts the sign-in. A suspended account shows its reason and our contact on the sign-in page (`suspension`, `VidhiSuspendedNotice`).
* **Sign-in**: Someone who accepts the terms on the sign-in page is not asked again on the terms page.
* **Reports**: Added `VidhiReportDecisions`, which shows what our team is checking or has decided about a booking.
* **Updates**: Added `VidhiUpdateScreen` with a button that opens the Play Store, `loadAppPolicy` and `isVidhiVersionOutdated`.
* **Dates**: Added `vidhiDateTime`, one date format for both apps, such as `5 Jan 2027 · 4:00 PM`.
* **Texts**: The terms are written in plain words and promise only messages that are really sent. More server messages have a Hindi and a Kannada version.
* **Deprecated**: The notification and reminder switches of `VidhiApiClient`, because nothing used them.

## 1.6.0

* **Texts**: `trServer` puts server messages written for developers or staff in plain words, in English, Hindi and Kannada (`serverWording`).
* **Texts**: Hindi and Kannada for the time left to pay, a payment that came too late, and why a booking was cancelled.

## 1.5.1

* **Texts**: Hindi and Kannada for asking a customer's name and photo after the first sign-in.

## 1.5.0

* **Texts**: Hindi and Kannada for adding, changing and removing a customer's photo, and for photos the server cannot read.

## 1.4.0

* **Photos**: `VidhiAvatarButton` and the profile sheet show the person's photo when `api` and `photoUrl` are given, and the initials otherwise. Added `VidhiPhotoCircle` for a round photo anywhere else.
* **Verified**: Added `VidhiVerifiedTick`, a small green tick, `VidhiVerifiedName`, a name with the tick after it, `verified` on `VidhiPanditAvatar` and `VidhiAvatarButton`, and `isVerified` on `AvailablePanditModel`.

## 1.3.0

* **Requirements**: Needs Flutter 3.44 and Dart 3.12 or newer.
* **Dependencies**: Moved to `flutter_secure_storage` 11 and `geolocator` 14. An app that uses `geolocator` itself needs version 14 too. On Android, a sign-in saved by an older version may no longer be readable; the user then signs in once more.
* **Sign-in**: If the phone cannot read its saved sign-in, the user is asked to sign in again instead of seeing an error.
* **Code quality**: Fixed the analysis warning in `VidhiApiClient` and formatted all files with `dart format`.

## 1.2.0

* **Tests**: Added `package:vidhi_core/testing.dart` with `missingVidhiTexts()`, so each app can check that all its texts have a Hindi and a Kannada version.

## 1.1.0

* **Languages**: Every text is now shown fully in English, Hindi or Kannada. Added `tr(...)`, `trServer(...)`, `vidhiPujaName(...)`, `vidhiNotes(...)`, `vidhiSpokenLanguages` and the `vidhiLanguage` notifier; `VidhiApiClient.setLanguage` switches the whole app at once. **Changed:** wrap `MaterialApp` in a `ValueListenableBuilder` on `vidhiLanguage` to pick up the switch.
* **Pandit photo**: Added `VidhiPanditAvatar`, a round photo with a star rating badge, and `photoUrl` / `ratingCount` on `AvailablePanditModel`.
* **Messages**: Added `VidhiNotice` and `VidhiStatusChip` in light green, yellow, red and blue. `showVidhiMessage` uses the same colours; pass `kind` to choose one.
* **Uploads**: `VidhiApiClient.send(...)` takes a `VidhiTransfer` that reports progress and can be cancelled. A slow upload is no longer cut off after 60 seconds while it is still moving.
* **Forms**: Added `VidhiAddressForm` / `VidhiAddressFields` for a full written address, `showVidhiTermsSheet` with `VidhiTermsConsent` (agree only after reading to the end; every checkbox shows the same answer), and `vidhiDocumentError`, `vidhiMobile` and `VidhiCapitals` for ID and phone checks.
* **Map picker**: Location problems now show inside the sheet instead of behind it.
* **Layout**: `VidhiButton` labels shrink to fit instead of being cut off, and rows inside `VidhiCard` show their tap ripple.
* **Bookings**: Added shared dialogs to cancel a booking, report a problem and open links.
* **Accounts**: Added `deleteVidhiAccount` and `confirmVidhiDelete`. The button of `confirmVidhiDelete` can be renamed, for example to Remove. Deleting needs the word DELETE before the button works, and the profile sheet asks for a name instead of closing on a blank one.
* **Reviews**: Added `vidhiDocumentName` and `vidhiReviewNote`, so a rejected document is named in the reader's language.
* **Sign-in**: Users stay signed in. The client swaps its refresh token for a new session when the old one expires.
* **API client**: Added `getBytes` for protected images and clearer messages when the server is busy or unreachable.
* **Wording**: "Verified Panditji" is now "ID-checked Panditji". The terms now say when phone numbers are shared.

## 1.0.6

* **Referrals**: Added reusable `VidhiReferralsScreen` wired to `/v1/promotions/referrals/me` and `/v1/promotions/referrals/apply` with copyable code, reward stats, apply-code form, and referral history.

## 1.0.5

* **Auth UX**: Added automatic country-code prefixing (`defaultCountryCode: '+91'`) and `OtpLoginScreen.normalizePhone(...)` so users can type 10-digit numbers without manually entering `+91` (still supports pasting `+91...` or leading `0`).
* **Consent enforcement**: Privacy Policy & Terms checkbox is now visible before **Send OTP** as well as during **Verify & Continue**, and disables both actions until checked.

## 1.0.4

* **Analytics (`DEF-029`)**: Added non-blocking `VidhiApiClient.trackFunnelEvent(...)` helper for PII-free funnel tracking (`puja_viewed`, `slot_picked`, `payment_started`, `paid`, `completed`).

## 1.0.3

* **Security (`DEF-006`)**: Stored JWT access/refresh tokens in OS-backed encrypted storage (`flutter_secure_storage` — Android Keystore / iOS Keychain) with automatic migration from legacy `SharedPreferences`.
* **Privacy**: Unchecked consent by default on `TermsConsentScreen` with localized DPDP Act 2023 notice (`en`, `hi`, `kn`).
* **Security (`DEF-016`)**: Removed hardcoded default phone number from `OtpLoginScreen`.
* **Theme**: Fixed `VidhiTheme.panditTheme()` and `VidhiTheme.customerTheme()` explicit light-mode text and `InputDecorationTheme` colors to prevent white/low-contrast text on dark-mode devices.

## 1.0.2

* Upgraded `flutter_map` (`^8.0.0`), `geocoding` (`^5.0.0`), and `latlong2` (`^0.10.1`) to latest stable versions.
* Added optional feature-toggle flags across `VidhiMapPickerSheet`, `OtpLoginScreen`, `VidhiSamagriChecklistCard`, and `VidhiSankalpCard` so consumers can enable or disable optional fields.
* Added comprehensive `dartdoc` comments and a runnable `example/` app.
* Updated author attribution for Abhishek Jaiswal (`1rn19cs003`).

## 1.0.1

* Switched `VidhiMapPickerSheet` to free Esri World Street Map tiles (no API key required).
* Added floating **Current Location** button inside `VidhiMapPickerSheet` (`geolocator`) and updated labels to **Select Location** / **Confirm Location**.
* Added `contactName` and `contactPhone` to `AddressModel`.

## 1.0.0

* Initial release of `vidhi_core` with shared theme, atomic UI components (`VidhiButton`, `VidhiCard`, `VidhiBadge`, `VidhiDropdown`, `VidhiSettingTile`, `VidhiSkeletonList`, `VidhiStateView`), `VidhiSplashScreen`, `OtpLoginScreen`, `TermsConsentScreen`, `VidhiMapPickerSheet`, and `VidhiApiClient`.
