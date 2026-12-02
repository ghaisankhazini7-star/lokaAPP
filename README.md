# Jelajah Nusantara

A Flutter travel prototype for exploring destinations across Indonesia. The app
uses in-memory demo data and Flutter Material widgets only.

## Features

- Splash, sign-in, and registration flows
- Jelajah logo on the Flutter splash screen and Android launcher icon
- Plus Jakarta Sans bundled locally
- Home categories and six destination cards
- Live destination search with a two-column Explore grid
- Favorites synced across Home, Explore, destination details, and Favorites
- Destination detail pages with trip information and a demo booking sheet
- Editable profile fields saved locally on the device
- Profile page with saved places, trip history, settings, and sign-out actions
- Destination photos use bundled assets; Upcoming Tours thumbnails are disk-cached after first load

## Run

```sh
flutter pub get
flutter run
```

Sign-in and registration remain local prototype flows; they do not authenticate
an account or send data to a backend. Google and Facebook buttons explain that
OAuth setup is required and do not claim to sign a user in. Profile fields use
device-local preferences. Destination photos use bundled local files from
`assets/brand/`; Upcoming Tours retains its original remote thumbnails, which
are cached after loading and require an internet connection the first time.
Plus Jakarta Sans is distributed under the SIL Open Font License in
`assets/fonts/OFL.txt`.

## Verify and build

```sh
flutter analyze
flutter test
flutter build apk --release
```
