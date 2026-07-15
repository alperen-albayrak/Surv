# Mac mini M4 setup

The M4 Mac mini with 32 GB memory is more than sufficient for this project. iOS Simulator runs natively on Apple silicon; no Rosetta configuration or excluded simulator architecture should be necessary.

## 1. Install Xcode

Install a full Xcode release capable of building iOS 17 applications. The project was created with Xcode 16 metadata, so Xcode 16 or a compatible later release is recommended.

After installation, select it as the active developer directory:

```bash
sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
xcodebuild -version
xcode-select --print-path
```

If Xcode is installed under a versioned name, replace the path accordingly.

Launch Xcode once and allow it to install requested components. From the terminal, first-launch tasks can also be initiated with:

```bash
sudo xcodebuild -runFirstLaunch
```

If prompted for the license, read and accept it through Xcode or the command-line prompt.

## 2. Install an iOS Simulator runtime

In Xcode, open Settings > Components (or Platforms, depending on Xcode version) and install an iOS runtime that is iOS 17 or newer.

Verify available devices:

```bash
xcrun simctl list devices available
```

Simulator is enough for UI, navigation, local persistence, and unit tests. A physical iPhone is required for meaningful compass, barometer, motion, pedometer, and torch testing.

## 3. Configure Git

Verify Git:

```bash
git --version
```

Configure an identity if the Mac has not been used for development:

```bash
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
```

Use an SSH key or credential manager appropriate for the repository host. Do not commit signing certificates, private keys, provisioning profiles, Apple account credentials, or machine-specific Xcode user data.

## 4. Clone the repository

Replace the placeholder with the repository's actual remote URL:

```bash
git clone <repository-url> Surv
cd Surv
git status
```

Expected top-level entries include:

```text
Surv.xcodeproj
Surv/
SurvTests/
docs/
README.md
THIRD_PARTY_NOTICES.md
```

## 5. Inspect the project from the command line

```bash
xcodebuild -project Surv.xcodeproj -list
```

Expected important output:

- target `Surv`
- target `SurvTests`
- scheme `Surv`
- Debug and Release configurations

Then list destinations known to the selected Xcode installation:

```bash
xcodebuild \
  -project Surv.xcodeproj \
  -scheme Surv \
  -showdestinations
```

## 6. Open in Xcode

```bash
open Surv.xcodeproj
```

There is no `.xcworkspace` because the project has no CocoaPods or other generated workspace dependency. Open the `.xcodeproj` directly.

## 7. Initial Xcode review

Before the first run:

1. Select the Surv project in the navigator.
2. Select the Surv target.
3. Confirm the deployment target is iOS 17.0.
4. Open Signing & Capabilities.
5. Select your development team.
6. Replace `com.example.Surv` with a bundle identifier controlled by you.
7. Select an iOS Simulator or connected iPhone.
8. Build with Product > Build.

See [Signing and device setup](signing-and-device.md) for details.

## Apple-silicon notes

- Do not add `EXCLUDED_ARCHS=arm64` for Simulator; that workaround belongs to older Intel-only binary dependencies and is inappropriate here.
- Surv has no third-party binary frameworks, so all project source should compile natively for Apple silicon Simulator.
- If Xcode itself is unexpectedly running through Rosetta, quit it, inspect the app in Finder > Get Info, and clear “Open using Rosetta” unless another project specifically requires it.
- Derived data and Simulator runtimes can consume significant disk space even though this repository is small.

## Optional command-line quality-of-life tools

No additional tool is required to build Surv. Tools such as `xcbeautify` may improve log readability, but do not make the build depend on them unless that decision is documented and reproducible.
