# ADR 0001: Native SwiftUI implementation

- Status: Accepted
- Decision date: Initial iOS foundation

## Context

Trail Sense is an Android application. Surv needs to reference its product philosophy and field interactions while behaving like a first-class iOS application.

## Decision

Implement Surv in Swift and SwiftUI using Apple sensor frameworks directly. Do not embed the Android application, translate Android views mechanically, use a web view, or introduce a cross-platform runtime.

## Consequences

### Positive

- direct access to Core Location, Core Motion, AVFoundation, Charts, and platform accessibility
- native navigation, forms, lists, tabs, typography, dynamic type, and dark appearance
- small dependency and supply-chain surface
- clear Apple signing, profiling, testing, and distribution workflow

### Negative

- Android Trail Sense implementation code cannot be shared directly
- feature parity requires independent Swift implementations and validation
- Android-specific behavior must be reinterpreted for iOS lifecycle and permission rules
- two platforms would require separate maintenance if Surv becomes a companion port

## Guardrail

“Directly inspired by Trail Sense” refers to goals, feature selection, and interaction patterns. Surv must retain its own name, bundle identity, platform implementation, safety review, and attribution.
