# ADR 0002: Offline operation and local storage

- Status: Accepted
- Decision date: Initial iOS foundation

## Context

The app is meant for trail and field situations where service may be absent. Location data is sensitive, and remote dependencies can become unavailable exactly when the tools are needed.

## Decision

- Include no networking implementation in the initial application.
- Require no account.
- Store beacons, pressure history, packing items, selected beacon, and onboarding state locally.
- Calculate navigation and astronomy values on-device.
- Use Apple hardware sensors directly.

## Consequences

### Positive

- deterministic behavior without cellular or Wi-Fi service
- no application-operated server holding coordinates
- no authentication, sync conflict, or server outage failure mode
- simple local architecture

### Negative

- no cloud restore or cross-device synchronization implemented by Surv
- no live forecast, online map, terrain download, or remote data correction
- device loss or app deletion can remove user-created data
- `UserDefaults` will not scale to route tracks or attachments

## Enforcement

Code review and release checks should search application sources for networking frameworks and remote URLs. Any future online feature requires a new architecture decision, an offline fallback, a privacy review, and explicit user-facing behavior.
