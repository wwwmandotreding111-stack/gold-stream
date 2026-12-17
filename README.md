# GOLD STREAM

Premium streaming application foundation.

## Product scope
- Android phones and tablets.
- Android TV / Google TV support with remote-friendly navigation.
- Separate Samsung Tizen and LG webOS TV clients are required for native TV-store distribution.
- iOS is intentionally out of the current scope and is deferred.
- Arabic (RTL) and English (LTR).
- Black and gold visual identity.
- Configurable 4, 6, or 8 digit app access PIN.
- Live channels, licensed movies and series, favorites, continue watching, and user-provided M3U playlists where lawful.
- Push notifications for new content and app updates.
- Google Mobile Ads integration only on supported mobile placements and subject to Google policies.
- Version/update messaging with platform-specific official download destinations.

## Current delivery priority
1. Android mobile.
2. Android TV / Google TV.
3. Samsung Tizen.
4. LG webOS.
5. iOS deferred until explicitly requested.

## Architecture
The Flutter client is the shared Android/mobile foundation. TV platform packages and store submissions are separate deliverables. A production release also needs a backend for accounts, content metadata, entitlements, notification delivery, update configuration, and secure PIN policy.

## Important release requirements
Only publish content that is licensed for distribution or supplied by the user with the necessary rights. Never embed private signing keys, API secrets, ad unit IDs, or administrator credentials in source control.

## Current status
Initial repository setup. No production streaming catalog, backend, app-store listing, or installable build has been created yet.
