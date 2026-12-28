# Publish Configuration for `zuraffa_messaging`

<!-- Managed with the publish-manager skill. Edit if the workflow changes. -->

## Package Manager

- **Type**: `pub.dev`
- **Packages** (in publish order — the app package first; the federated
  adapters declare their in-family dependency hosted):
1. `zuraffa_messaging_platform_interface`
2. `zuraffa_messaging_android`
3. `zuraffa_messaging_ios`
4. `zuraffa_messaging_macos`
5. `zuraffa_messaging`
- **All packages are public**

## Scripts

- **Pre-publish**: `./scripts/prepare_for_publish.sh <version>` — creates `publish-<version>` branch, bumps all package versions + in-family constraints, propagates the root CHANGELOG entry into each package, commits
- **Publish**: `./scripts/publish.sh` — dry-run + publish per package in order, waits for pub.dev propagation (needs dart/flutter on PATH)
- **Post-publish**: `./scripts/push_to_master.sh -f` — merges the publish branch to master, tags, pushes, deletes the branch
- **Restore dev**: the family resolves by path through the root Dart workspace (`workspace:` in `pubspec.yaml`), so the adapters need no overrides. `./scripts/restore_dev_setup.sh` writes the untracked `pubspec_overrides.yaml` the example app (not a workspace member) needs to resolve the unpublished family. Run it after cloning; the file is gitignored and dev-only

## Workflow

1. Write the release notes as a `## <version>` entry at the TOP of the root `CHANGELOG.md`
2. `./scripts/prepare_for_publish.sh <version>`
3. `git push origin publish-<version>`
4. `bash scripts/publish.sh` (allow 10-30 min: propagation waits between packages)
5. `bash scripts/push_to_master.sh -f`

## Notes

- Sibling path overrides never need converting: they live in the untracked `pubspec_overrides.yaml` written by `restore_dev_setup.sh`, so the committed manifests (and anything pub publishes) carry hosted constraints only.
- Sibling packages fail `dart pub publish --dry-run` until their hosted in-family dependencies exist on pub.dev — publish in order and each dry-run goes green in turn.
- pub.dev's new-package rate limit can block first publishes of a whole family at once — re-run `publish.sh` later; it is idempotent.
- The platform adapters are Flutter plugin packages (native Kotlin/Swift halves); `dart pub publish` validates them server-side like any other package.

---

**Mono version policy:** every package in the zuraffa fleet shares one version number. Bump the whole fleet with `../zuraffa/scripts/update_fleet.sh <version>`. Whenever a version is updated, the install guide in this repo's README.md MUST be updated to that release version in the same change — no old version constraints may linger in README install snippets. Dependency constraints on `zuraffa` itself must move to `^<version>` in the same bump.
