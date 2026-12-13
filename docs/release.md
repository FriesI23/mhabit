# Pre-Released: pre-v1.27.26+215

## ✨ Features

- Choose whether each habit locks its score at 100 or continues scoring after
  reaching 100. **Keep** locks the score by default. **Continue** lets missed
  days lower the score and later check-ins raise it again. Backups and WebDAV
  sync preserve this setting (#734, #736).

## 🐛 Fixes

- Keep chart scores within the 0–100 range (#733, #736).

## 🌐 Localization

- Update Welsh translation, thanks to Jon Stevenson's contribution on Weblate.
  Welsh is now available in the app, and the iOS widget translation is complete
  (#726, #730).
- Update Esperanto translation, thanks to Jon Stevenson's contribution on
  Weblate. This includes updates to the app and iOS widget (#726, #730).
- Update Spanish translation, thanks to Jon Stevenson's contribution on
  Weblate. This includes updates to the app and iOS widget (#730).

## 📝 Documentation

- Document how to rebuild the font cache if the Flatpak app starts without
  opening a window (#728).
  [Installation guide](https://github.com/FriesI23/mhabit/wiki/Installation#flatpak-starts-but-no-window-appears)

[Full Changelog](https://github.com/FriesI23/mhabit/compare/v1.27.25+214...pre-v1.27.26+215)
