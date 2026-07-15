# Development workflow

## Before changing code

1. Read the relevant architecture and feature document.
2. Check `git status` and preserve unrelated work.
3. Identify the owning layer: model, store, service, utility, view, resource, or project setting.
4. Decide whether the change adds permissions, persistence, background behavior, networking, safety claims, or third-party code.
5. Define tests and physical-device validation before implementation.

## Branch and commit practice

Use the repository's chosen collaboration policy. Keep commits focused and include tests/docs with behavior changes. Do not combine generated Xcode user state, signing material, or unrelated formatting.

## Source conventions

- Use SwiftUI native controls where practical.
- Keep shared hardware managers out of views.
- Keep numeric algorithms in utilities with unit tests.
- Mark UI-observed mutable service/store objects `@MainActor`.
- Keep service published properties read-only to consumers when only the service should mutate them.
- Prefer explicit units in names such as `hectopascals`, `meters`, or `duration` documentation.
- Use stable Codable raw values for persisted enums.
- Provide graceful nil/unavailable UI for optional hardware.
- Use monospaced digits for changing numeric readouts.
- Put reusable colors/components in `Theme.swift` rather than duplicating literals.

## Adding a source file

The project uses explicit file membership.

1. Create/add the file through Xcode when possible.
2. Place it in the matching filesystem directory.
3. In File Inspector, check the Surv target for app code or SurvTests for tests.
4. Verify the file appears in Build Phases > Compile Sources.
5. Commit both the file and `project.pbxproj` change.

## Local verification loop

```bash
xcodebuild \
  -project Surv.xcodeproj \
  -scheme Surv \
  -destination 'generic/platform=iOS Simulator' \
  -derivedDataPath .build/DerivedData \
  CODE_SIGNING_ALLOWED=NO \
  build
```

Then run tests on a concrete Simulator destination and manually exercise the changed feature on relevant hardware.

## Behavior changes require documentation changes

Update these sources of truth as appropriate:

- feature behavior under `docs/features/`
- algorithms/constants under `docs/reference/`
- persistence keys/retention under `docs/architecture/persistence.md`
- permissions/privacy inventory
- manual test plan
- limitations/roadmap
- release checklist

## Offline enforcement

Before merging, search for accidental network additions:

```bash
rg -n 'URLSession|Network|NWConnection|WebKit|http://|https://' Surv --glob '*.swift'
```

Documentation URLs do not violate runtime offline behavior. A runtime network requirement needs explicit product and architecture approval, not a silent utility call.

## Dependency policy

The current app has no third-party dependency. Before adding one, document:

- why Apple frameworks/local code are insufficient
- offline behavior
- binary size and performance
- licensing
- privacy manifest/data collection
- maintenance health
- minimum platform impact
- testability and removal plan

## Xcode project conflict handling

`project.pbxproj` conflicts are easy to damage. Prefer coordinating file additions. If a conflict occurs:

1. Understand both branches' file references, build files, groups, and source-phase entries.
2. Preserve both intended files/targets.
3. Open the resolved project with `xcodebuild -list` and Xcode.
4. Build both targets.
5. Do not resolve by discarding an entire project file unless that is demonstrably correct.

## Definition of done

- expected behavior implemented
- unit tests added/updated for pure logic
- permission and unavailable states handled
- Simulator build and tests pass
- relevant physical-device tests pass
- no unintended online dependency
- docs updated
- release implications identified
- no unrelated files or secrets committed
