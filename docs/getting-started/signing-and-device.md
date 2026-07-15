# Signing and physical-device setup

The repository intentionally contains no development team and uses placeholder bundle identifiers. Each developer or organization must configure its own Apple signing identity.

## Bundle identifiers

Current placeholders:

- app: `com.example.Surv`
- tests: `com.example.SurvTests`

Choose a reverse-DNS identifier controlled by you, for example:

```text
com.yourorganization.surv
com.yourorganization.surv.tests
```

Identifiers must be unique within Apple's ecosystem for distribution. Avoid using Kyle Corry's or Trail Sense's package identity.

## Automatic signing in Xcode

1. Open `Surv.xcodeproj`.
2. Select the project, then the Surv target.
3. Open Signing & Capabilities.
4. Keep “Automatically manage signing” enabled.
5. Select your team.
6. Set the unique app bundle identifier.
7. Select the SurvTests target and give it a matching test identifier/team if Xcode does not resolve it automatically.

Do not commit a personal team ID unless the repository's ownership policy explicitly calls for a shared organization team setting.

## Apple account and certificates

Add the Apple account in Xcode Settings > Accounts. Xcode can create a development certificate and provisioning profile when automatic signing is enabled.

Never add these to Git:

- `.p12` certificate exports
- certificate passwords
- private keys
- downloaded provisioning profiles
- App Store Connect API private keys
- Apple ID passwords or app-specific passwords

## Connect an iPhone

1. Connect by USB.
2. Unlock the iPhone.
3. Tap Trust on the device if prompted and confirm on macOS.
4. In Finder, confirm the device is visible.
5. In Xcode, open Window > Devices and Simulators.
6. Wait for device preparation to complete.
7. Enable Developer Mode on the iPhone if iOS requests it, then restart/confirm as directed.
8. Select the device in the scheme destination menu.

After initial pairing, network debugging can be enabled if desired, but USB is simpler for the first hardware tests.

## First launch permission strategy

For a normal happy-path run:

- grant precise When In Use location
- grant Motion & Fitness access if prompted
- allow any camera-related prompt required by the selected OS/device behavior

For validation, delete/reinstall the app or reset privacy permissions between scenarios so each authorization path is tested deliberately.

## Free versus paid Apple accounts

A personal/free team may support local device development with limitations on provisioning duration and capabilities. App Store/TestFlight distribution requires the appropriate Apple Developer Program access. Consult the account's current Apple portal status rather than relying on assumptions in this repository.

## Device log capture

Use Xcode's debug console while running. For crashes or system-level permission issues, open Window > Devices and Simulators, select the device, and inspect device logs.

## Signing troubleshooting checklist

- Bundle identifier is unique and syntactically valid.
- Correct team is selected for both targets.
- Apple account session is valid in Xcode.
- Device is registered or automatic signing can register it.
- Development certificate is not expired/revoked.
- iPhone trusts the Mac and Developer Mode is enabled.
- No manually configured profile conflicts with automatic signing.
- The selected deployment target is supported by the connected iOS version.
