## 8.0.0-dev.72 - 2026-12-30

Release 8.0.0-dev.72: core/codegen 8.0.0-dev.72, zorphy 3.11.8, zuraffa_ci 1.5.13, mutation_test 2.0.11, mutation_gate 0.20.2

## 8.0.0-dev.70 - 2026-12-28

Mono-version alignment to 8.0.0-dev.70 (zuraffa_core ^8.0.0-dev.70, zorphy 3.11.7, zuraffa_ci 1.5.12, mutation_gate 0.20.1, mutation_test 2.0.9).

## 8.0.0-dev.58 - 2026-12-21

### Changed
- Mono-version alignment to 8.0.0-dev.58: fleet deps and the mutation toolchain floors move together.

# Changelog

## 8.0.0-dev.37

- Align the federated family onto `zuraffa_core` 8.0.0-dev.37 and Zorphy 3.8.2:
  drop the emergency `zorphy_annotation` 3.6.2 overrides and `<3.7.0` upper
  bounds left over from the zuraffa_core 8.0.0-dev.34 window, and regenerate
  the Zorphy parts against `zorphy` 3.8.2. `prepare_for_publish.sh` now accepts
  the fleet's `X.Y.Z-dev.N` release line.

## 0.1.0

- Initial release of the `zuraffa_messaging` federated family: the
  app-facing channel-routed messaging core, and the Android (Kotlin,
  SharedPreferences), iOS (Swift, UserDefaults), and macOS (Swift,
  UserDefaults) platform adapters with their contract conformance kits.
