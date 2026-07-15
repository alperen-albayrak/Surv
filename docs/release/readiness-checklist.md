# Release readiness checklist

The current repository is a functional development foundation, not a distribution-ready App Store package. Complete every applicable item and record evidence for the intended release commit.

## 1. Identity and branding

- [ ] Replace `com.example.Surv` with the production bundle identifier.
- [ ] Replace `com.example.SurvTests` consistently.
- [ ] Select the organization development team.
- [ ] Add unique, final, opaque 1024×1024 app-icon artwork and verify all generated variants.
- [ ] Confirm product name and App Store name availability.
- [ ] Define support contact, privacy policy location, marketing identity, and copyright holder.
- [ ] Keep Trail Sense attribution and MIT notice.
- [ ] Do not present Surv as official or affiliated with Trail Sense.

## 2. Versioning

- [ ] Set `MARKETING_VERSION` to the release version.
- [ ] Increment `CURRENT_PROJECT_VERSION` for every uploaded build.
- [ ] Confirm `CFBundleShortVersionString` and `CFBundleVersion` resolve as intended; the explicit plist currently contains literal `1.0` and `1`, so synchronize or convert them to build-setting substitutions.
- [ ] Tag the exact release commit according to repository policy.

## 3. Compilation and tests

- [ ] Debug Simulator build succeeds.
- [ ] Release Simulator build succeeds.
- [ ] All unit tests pass.
- [ ] Static analyzer completes without unreviewed findings.
- [ ] Physical-device Debug build succeeds.
- [ ] Signed Release archive succeeds.
- [ ] No unexpected compiler, linker, asset-catalog, or signing warnings remain.
- [ ] Test upgrade from the previous released build without deleting user data.

## 4. Functional device validation

- [ ] Complete the [manual device test plan](../testing/manual-device-test-plan.md).
- [ ] Test at least one barometer-equipped iPhone.
- [ ] Test oldest supported iOS version or revise the support statement.
- [ ] Test current iOS release used for submission.
- [ ] Test an iPad layout or remove iPad from `TARGETED_DEVICE_FAMILY` if unsupported.
- [ ] Test permitted landscape orientations or restrict the plist to orientations that work correctly.
- [ ] Verify torch always turns off when expected.
- [ ] Verify denied permissions never crash or fabricate sensor readings.

## 5. Safety and calculation review

- [ ] Independently validate bearings and distance behavior.
- [ ] Compare solar events across representative latitudes, time zones, seasons, and UTC day rollovers.
- [ ] Review moon-phase accuracy claims and keep approximation wording.
- [ ] Review pressure-trend labels and altitude-movement warning.
- [ ] Review lightning constant and shelter warning.
- [ ] Review water-treatment wording and high-altitude threshold with an appropriate subject-matter source before public release.
- [ ] Verify pedometer distance is always described as an estimate.
- [ ] Ensure store listing does not promise capabilities absent from the build.

## 6. Privacy and security

- [ ] Confirm there is still no unintended networking or telemetry.
- [ ] Confirm persisted data inventory matches documentation.
- [ ] Review current Apple privacy-manifest and required-reason API requirements.
- [ ] Complete App Store privacy declarations from actual shipped behavior.
- [ ] Review backup behavior and local-only wording.
- [ ] Confirm usage descriptions are accurate, specific, and localized if shipping multiple languages.
- [ ] Inspect the archive for unexpected embedded frameworks.
- [ ] Confirm no secrets, private signing material, personal team metadata, or developer account data are committed.

## 7. Accessibility and localization

- [ ] Test VoiceOver.
- [ ] Test largest Dynamic Type sizes.
- [ ] Test Increase Contrast, Bold Text, Button Shapes, and Reduce Motion.
- [ ] Review touch-target sizes.
- [ ] Verify meaning is not conveyed only by color.
- [ ] Decide supported languages and localize user-facing strings/permission text as needed.
- [ ] Test right-to-left layout if an RTL language is offered.
- [ ] Verify units/localized measurement formatting in metric and US locales.

## 8. Lifecycle, power, and performance

- [ ] Profile launch and navigation with Instruments.
- [ ] Profile energy use during prolonged compass/motion updates.
- [ ] Confirm service behavior on background/foreground transitions.
- [ ] Test low power mode and low battery.
- [ ] Test memory warnings and repeated tab navigation.
- [ ] Test clock, time-zone, and local-midnight transitions.
- [ ] Decide whether sensor services should stop while the app is inactive.

## 9. Store metadata and legal

- [ ] Prepare accurate screenshots on required device sizes.
- [ ] Write description and keywords without misleading survival guarantees.
- [ ] Provide support and privacy information.
- [ ] Complete age/content/export-compliance questions accurately.
- [ ] Include open-source acknowledgements.
- [ ] Review Trail Sense MIT compliance and separately licensed content boundaries.
- [ ] Confirm the name, artwork, copy, and screenshots do not imply Trail Sense endorsement.

## 10. Archive

After signing configuration is complete, Xcode Organizer is the recommended archive/upload workflow: Product > Archive.

A command-line archive can be created with:

```bash
xcodebuild \
  -project Surv.xcodeproj \
  -scheme Surv \
  -configuration Release \
  -destination 'generic/platform=iOS' \
  -archivePath .build/Surv.xcarchive \
  archive
```

Review the archive in Organizer before validation/distribution. Do not suppress signing or validation failures for a release artifact.

## Release evidence

Retain:

- release commit and tag
- Xcode build version
- test result bundle/log
- manual test matrix
- analyzer result
- archive metadata
- known-issue list and accepted risks
- privacy and safety review sign-off
