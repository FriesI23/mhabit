<!-- markdownlint-disable no-inline-html first-line-heading -->

Provide multi install ways on each platform,
and ensure at least one installable package is available for download
from the [Release page][github-releases].

## Android

### Google Play

Get [**Table Habit**](https://play.google.com/store/apps/details?id=io.github.friesi23.mhabit&referrer=utm_source%3Dappwiki)

### F-Droid / IzzyOnDroid

- Stable Version
- Install an Update from Store

Search and download app using ["F-Droid App Store"][fdroid-app] or download by visiting:

| ["F-Droid"][fdroid-myapp] | ["IzzyOnDroid"][lzzyondroid-myapp] |

### Github: APK

- Stable Version
- Beta Version

Fetch last version's `*.apk` file from ["Github Releases"][github-releases] page.
Beta version marked as `pre-release`.

## iOS

### Apple Store

Get [**Table Habit**](https://apps.apple.com/app/table-habit/id6744886469)
or become a [Beta Tester](https://testflight.apple.com/join/aJ5PWqaR)

### AltStore / SideStore - Custom Source

- Stable Version
- Install an Update from Store

> **Requires** either a free Apple ID (with 7-day / 3 self-signed apps limit),
> a paid developer account, or EU users on iOS 17.4+ with sideloading enabled.

1. Install [**AltStore**][altstore] / [**SideStore**][sidestore] follow official instructions.
2. Press ["AltStore Source"][altstore-source] / ["SideStore Source"][sidestore-source],
   then press `Add to *Store` on opened page, this will add new source
   named `Friesi23's Source` at your store's app.
3. Click `Friesi23's Source`, find `Table Habit` and tap install button.

### Github: IPA

- Stable Version
- Beta Version

> **Requires** either a free Apple ID (with 7-day / 3 self-signed apps limit),
> a paid developer account, or a jailbroken device.

1. Install a **Sideloaded-support Store** or a **Jailbreak-Support Store** (e.g. `ThrollStore`).
2. Download `mhabit-unsigned.ipa` on your iOS device directly from ["Github Releases"][github-releases].
3. Open Store app and switch to `My Apps` Tab, Click `+` button in the top-left corner of the screen,
   select prev-downloaded `.ipa` file.

## macOS

### Mac Apple Store

Get [**Table Habit**](https://apps.apple.com/app/table-habit/id6744886469)
or become a [Beta Tester](https://testflight.apple.com/join/aJ5PWqaR)

### HomeBrew - mas

- Stable Version
- Install an Update by `mas upgrade` command

> **Requires** [`mas`][mas-cli] (Mac App Store command line interface),
> and you must be signed in to the Mac App Store with your Apple ID.

1. Open `Terminal.app`.
2. Install `mas` by running `brew install mas` (skip if already installed).
3. Install **Table Habit** by running:

```shell
mas install 6744886469
```

Alternatively, install via [`Homebrew Bundle`][homebrew-bundle] with a `Brewfile`:

```ruby
brew "mas"
mas "Table Habit", id: 6744886469
```

```shell
brew bundle
```

### HomeBrew - Custom Tap

- Stable Version
- Beta Version
- Install an Update by `brew update && brew upgrade` command

1. Open `Terminal.app`.
2. Add Third-Party Repo by running `brew tap FriesI23/brew-repo`.
3. Install by running:

```shell
brew install table-habit
# for pre-release version, use:
brew install table-habit@beta
```

Alternatively, install via [`Homebrew Bundle`][homebrew-bundle] with a `Brewfile`:

```ruby
tap "FriesI23/brew-repo"
brew "table-habit"
# for pre-release version, use:
# brew "table-habit@beta"
```

```shell
brew bundle
```

### Github: DMG

- Stable Version
- Beta Version

1. Fetch last version's `*.dmg` file from ["Github Releases"][github-releases] page.
   Beta version marked as `pre-release`.
2. Double click `dmg` file, then drag app to `/Applications` folder (or `~/Applications`).

## Linux

### Flathub

- Stable Version
- Install an Update from Store

Download by visiting ["Flathub"][flathub-myapp] or running:

```shell
flatpak install flathub io.github.friesi23.mhabit
```

Ensure Flatpak is properly installed and Flathub is correctly configured,
more info see: [`Flathub - Setup`](https://flathub.org/setup)

### Github: Flatpak

- Stable Version
- Beta Version

1. Fetch last version's `*.flatpak` file from ["Github Releases"][github-releases] page.
   Beta version marked as `pre-release`.

   > Ensure to download correct architecture (aarch64/x86_64).

2. Running command below:

   ```shell
   flatpak install --user mhabit-<arch>.flatpak -y
   ```

### Flatpak starts but no window appears

If Table Habit keeps running without a window after an update, a stale font
cache in your Linux account may be the cause. Rebuilding it keeps your habits
and settings in place. [Issue #727](https://github.com/FriesI23/mhabit/issues/727#issuecomment-7197649807)

1. Stop Table Habit. If you started it from a terminal, press `Ctrl+C`.
2. In your file manager, open `~/.cache` and rename the `fontconfig` folder
   to an unused name such as `fontconfig.backup`.
3. Run `fc-cache -f` in your Linux terminal as your usual user, then open
   Table Habit again.

### GitHub: AppImage

- Stable Version
- Beta Version

1. Download the `.AppImage` for your architecture (`uname -m`) from [GitHub Releases][github-releases].
2. Run these commands in the download directory.

   ```shell
   chmod +x "mhabit-$(uname -m).AppImage"
   "./mhabit-$(uname -m).AppImage"
   ```

   > If FUSE is unavailable, append `--appimage-extract-and-run` to the second command.

AppImageUpdate checks stable builds for stable releases and beta builds for
pre-releases only.

## Windows

### Microsoft Store

Get [**Table Habit**](https://apps.microsoft.com/detail/9NG22PL73NGZ?referrer=appwiki&mode=direct)

### Scoop - Custom Bucket

- Stable Version
- Beta Version
- Install an Update by `scoop update / upgrade`

Ensure Scoop is properly installed, more info see: [Scoop - Quickstart](https://scoop.sh/)

1. Add Third-Party Bucket by running `scoop bucket add friesi23-bucket https://github.com/FriesI23/scoop-bucket`
2. Install by running:

```powershell
# Note: Administrator privileges are required during first installation
# because a self-signed certificate needs to be installed.
#
# e.g. gsudo scoop install friesi23-bucket/mhabit

# install
scoop install friesi23-bucket/mhabit
# or
scoop install friesi23-bucket/mhabit-beta
```

### GitHub: EXE

1. Open [GitHub Releases][github-releases]. Choose the latest stable release
   or a pre-release for beta builds.
2. Check **Settings > System > About > System type** and download
   `mhabit_x64_setup.exe` for x64 or `mhabit_arm64_setup.exe` for ARM64.
3. Run the installer. It installs Table Habit for the current user and adds a
   Start menu shortcut. A desktop shortcut is optional.

On Windows on Arm, use the native ARM64 installer. The x64 installer
checks the operating system architecture and does not run under emulation.

The EXE installation has no Windows package identity. Table Habit cannot
list previously displayed notifications or dismiss an individual notification
from Notification Center by ID. You can still cancel scheduled reminders.

If MSIX installation fails with `0x800B0109` (untrusted root) or
`0x800B010A` (certificate chain error), the EXE is another option.
It does not need App Installer or a machine-wide certificate import.
Windows may still show a SmartScreen warning for a self-signed download.
Check the source and compare the output of `Get-FileHash .\mhabit_x64_setup.exe`
(or the ARM64 equivalent) with the matching `.sha256` file.

To upgrade, close Table Habit and run the newer EXE. To uninstall, use
**Settings > Apps > Installed apps**. Uninstalling leaves your local data
in place. Before switching from MSIX or Microsoft Store, export your habits
and keep the backup until you verify your data in the new installation.
Import the backup if your habits are missing. Avoid running both copies together.

### Github: MSIX

- Stable Version
- Beta Version

1. Fetch last version's `*.msix` file from ["Github Releases"][github-releases] page.
   Beta version marked as `pre-release`.
2. Double click `MSIX` file and install.
   > If installtion failed due to signature issues,
   > please refer to [this](#cant-install-windows-app-via-msix-installer-show-signature-error) FAQ.

## FAQ

### Can't Install Windows App via MSIX Installer, show signature error

On a first-time attempt to install this MSIX, following prompt may appear:

> This app package’s publisher certificate could not be verified.
> Contact your system administrator or the app developer to obtain
> a new app package with verified certificates.
> The root certificate and all immediate certificates of the signature
> in the app package must be verified (0x800B010A).

This is because the MSIX installation package provided in Github/Releases/Assets
is a self-signed version, corresponding certificate must be trusted
on each machine which attempt to install it.

Install the certificate by following theese steps:

> See [**"Installing a test certificate directly from an MSIX package"**][msix-install-cert]
> for steps with screenshots.

1. Right click msix installer package, select **Properties**
2. Switch to **Digital Signatures** tab and click signer under **Embedded Signatures**
3. Click **Details**, in new window click **View Certificate**
4. In new window (Certificate), click **Install Certificate**
5. In **Certificate Import Wizard** window:
   1. Select **Local Machine** and click **Next**
   2. Select **Place all certificates in the following store**
   3. Click **Browse** and select **Trusted Root Certification Authorities**
   4. Click **Finish**.
6. Finally a dialog with "_The import was successful._" should be poped-up.

Or execute commands below:

```powershell
# run at administrator
$signature = Get-AuthenticodeSignature -FilePath "\path\to\your\mhabit.msix"
$certificate = $signature.SignerCertificate
Export-Certificate -Cert $certificate -FilePath ".\mhabit.crt"
Import-Certificate -FilePath ".\mhabit.crt" -CertStoreLocation Cert:\LocalMachine\Root
```

After operations above, this MSIX package should now be able to install successfully.

> Trusting self-signed certificate always carries some risks.
> Skipping signature verification to install via command below is also allowed:
>
> ```powershell
> Add-AppPackage -Path "\path\to\your\mhabit.msix" -AllowUnsigned
> ```

<!-- refs -->

[github-releases]: https://github.com/FriesI23/mhabit/releases
[fdroid-app]: https://f-droid.org/F-Droid.apk
[fdroid-myapp]: https://f-droid.org/packages/io.github.friesi23.mhabit
[lzzyondroid-myapp]: https://apt.izzysoft.de/fdroid/index/apk/io.github.friesi23.mhabit
[altstore]: https://altstore.io/
[sidestore]: https://sidestore.io/
[altstore-source]: https://friesi23.icu/altstore-repo/pages/altstore.html
[sidestore-source]: https://friesi23.icu/altstore-repo/pages/sidestore.html
[flathub-myapp]: https://flathub.org/apps/io.github.friesi23.mhabit
[msix-install-cert]: https://www.advancedinstaller.com/install-test-certificate-from-msix.html
[mas-cli]: https://github.com/mas-cli/mas
[homebrew-bundle]: https://github.com/Homebrew/homebrew-bundle

---

1. [2025-07-28] Migrated from: [`FriesI23/mhabit/README.md`][_migrate]

[_migrate]: https://github.com/FriesI23/mhabit/blob/09f6cabd6f7b2fa3aca1c087d48e9a6069c28033/README.md
