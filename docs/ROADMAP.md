# GOLD STREAM implementation roadmap

## Current platform scope
- [ ] Android phones and tablets — first priority.
- [ ] Android TV / Google TV — second priority.
- [ ] Samsung Tizen — separate TV client and store submission.
- [ ] LG webOS — separate TV client and store submission.
- [x] iOS deferred; excluded from the current development phase.

## Phase 1 — Client foundation
- [x] Flutter project manifest and initial Arabic RTL interface.
- [x] Black-and-gold theme.
- [x] Initial PIN entry screen (demo gate only).
- [x] Main navigation and notification inbox placeholder.
- [ ] Secure configurable PIN length (4 / 6 / 8) backed by server policy and device secure storage.
- [ ] English localization and complete RTL/LTR switching.
- [ ] Remote-control focus and directional navigation tests.

## Phase 2 — Backend and content
- [ ] Authentication, user profiles, device sessions, and entitlements.
- [ ] Content catalog for licensed films, series, episodes, and channels.
- [ ] User-managed M3U playlist import with clear rights/compliance guidance.
- [ ] Playback progress, favorites, search, subtitles, audio tracks, and quality selection.
- [ ] Admin console for content, users, subscription plans, announcements, and release metadata.

## Phase 3 — Notifications and updates
- [ ] Push notification registration and delivery.
- [ ] New content, new episode, live channel, and maintenance announcements.
- [ ] Version manifest with minimum supported version and platform-specific store/download URLs.
- [ ] In-app update prompt and mandatory-update policy where platform rules allow.

## Phase 4 — Monetization
- [ ] Google Mobile Ads SDK on supported Android mobile placements only.
- [ ] Consent and privacy disclosures, ad frequency controls, and test ad units.
- [ ] Review TV platform advertising rules separately; do not assume mobile ad SDKs work on TV.

## Phase 5 — Platform releases
- [ ] Android phone/tablet package and device testing.
- [ ] Android TV / Google TV build with D-pad navigation and TV playback validation.
- [ ] Samsung Tizen package and Samsung Seller Office validation.
- [ ] LG webOS package and LG Seller Lounge validation.
- [ ] iOS is deferred; no iOS build or App Store work in this phase.

## Release blockers
- No installable binary is produced by this repository commit alone.
- A real backend, licensed content sources, streaming playback implementation, app signing, privacy policy, store accounts, and device testing are required before public release.
- Never commit signing keys, admin PINs, service-role keys, or production secrets.
