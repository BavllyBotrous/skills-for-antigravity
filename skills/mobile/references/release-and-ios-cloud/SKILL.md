---
name: release-and-ios-cloud
description: "Mobile release automation with fastlane (match, gym, pilot, deliver, supply, CI setup) and cloud iOS build workflows for Windows/Linux developers (Expo EAS Build, Codemagic, GitHub Actions macOS runners)."
---

# Mobile Release Automation (`fastlane`) & Cloud iOS Builds

Concise operational playbook for automating iOS and Android releases with [fastlane](https://github.com/fastlane/fastlane) (MIT License; docs at [docs.fastlane.tools](https://docs.fastlane.tools)) and building/shipping iOS apps when developing on Windows or Linux.

## 1. Release Automation with `fastlane`

`fastlane` is a Ruby-based automation suite for code signing, building, screenshot capture, beta distribution, and store submission on both iOS and Android.

### Setup
- Install via Bundler (`Gemfile` with `gem "fastlane"`) and run with `bundle exec fastlane <lane>` for reproducible CI builds.
- Initialize in the native project directory (`ios/` or `android/`): `bundle exec fastlane init`.
- Key config files: `fastlane/Fastfile` (lanes), `fastlane/Appfile` (app identifier / package name), and `fastlane/Matchfile` (code signing repo).

### Core Actions
| Action | Platform | Purpose |
| :--- | :--- | :--- |
| `match` (`sync_code_signing`) | iOS | Syncs certificates & provisioning profiles across team/CI via an encrypted private Git repo, S3, or GCS bucket. Use `readonly: true` in CI. |
| `gym` (`build_app`) | iOS | Compiles and archives an Xcode workspace/project into a signed `.ipa`. |
| `pilot` (`upload_to_testflight`) | iOS | Uploads `.ipa` builds to TestFlight and manages tester groups / changelogs. |
| `deliver` (`upload_to_app_store`) | iOS | Uploads metadata, screenshots, and binaries to App Store Connect and optionally submits for review. |
| `gradle` + `supply` (`upload_to_play_store`) | Android | Builds a signed `.aab` (`bundleRelease`) and uploads to Google Play tracks (`internal`, `alpha`, `beta`, `production`) with staged rollouts. |

### Minimal `Fastfile` Example
```ruby
default_platform(:ios)

platform :ios do
  desc "Build and upload a beta to TestFlight"
  lane :beta do
    setup_ci if ENV["CI"]
    api_key = app_store_connect_api_key(
      key_id: ENV["ASC_KEY_ID"],
      issuer_id: ENV["ASC_ISSUER_ID"],
      key_content: ENV["ASC_KEY_CONTENT"],
      is_key_content_base64: true
    )
    match(type: "appstore", readonly: is_ci, api_key: api_key)
    build_app(scheme: "MyApp", export_method: "app-store")
    upload_to_testflight(api_key: api_key, skip_waiting_for_build_processing: true)
  end
end

platform :android do
  desc "Build AAB and upload to Google Play internal track"
  lane :internal do
    gradle(task: "clean bundleRelease")
    upload_to_play_store(
      track: "internal",
      json_key_data: ENV["PLAY_SERVICE_ACCOUNT_JSON"],
      aab: "app/build/outputs/bundle/release/app-release.aab"
    )
  end
end
```

### CI Best Practices
- **iOS Auth**: Prefer App Store Connect API Keys (`.p8` key stored as base64 secret) over Apple ID + 2FA app-specific passwords.
- **Keychain in CI**: Always call `setup_ci` before `match` so fastlane creates a temporary keychain and avoids interactive macOS keychain prompts.
- **Android Auth**: Use a Google Play Console Service Account JSON key (`SUPPLY_JSON_KEY_DATA`) and keep keystore secrets (`KEYSTORE_BASE64`, passwords, alias) in CI secret storage — never commit keystores or `.p8` files.
- **Version Bumping**: Auto-increment build numbers (`increment_build_number` / `latest_testflight_build_number` or CI run number) so store uploads never collide.

---

## 2. Building iOS Apps on Windows (or Linux)

### Why Local iOS Builds Require macOS
- Compiling iOS apps (`xcodebuild`), running the iOS Simulator, and signing `.ipa` archives require **Xcode**, which runs exclusively on **macOS**.
- On Windows or Linux, you can write and test Dart/Flutter, React Native/TypeScript, and Android code locally (including Android Emulator), but **iOS compilation and App Store submission must run on a macOS host or cloud build service**.

### Recommended Cloud iOS Build Options

#### Option A: Expo EAS Build (Best for Expo & React Native)
- Managed cloud macOS build workers that work directly from Windows/Linux terminals.
- Handles Apple certificates and provisioning profiles automatically via App Store Connect API.
- Key commands:
  ```bash
  npm install -g eas-cli
  eas login
  eas build:configure
  eas build --platform ios --profile preview     # Simulator or Ad Hoc / TestFlight
  eas build --platform ios --profile production  # App Store .ipa
  eas submit --platform ios                      # Upload to TestFlight / App Store
  ```
- Pair with `skills/mobile/references/expo/eas-app-stores/SKILL.md` and `eas-workflows/SKILL.md` for full EAS automation.

#### Option B: Codemagic (Best for Flutter, Native iOS, & Cross-Platform)
- Managed macOS CI/CD built specifically for mobile (`codemagic.yaml`).
- Supports Flutter (`flutter build ipa`), React Native, Capacitor, and native Swift/Xcode projects with built-in App Store Connect API key integration and automatic code signing.
- Ideal for Windows Flutter developers who want push-to-TestFlight without maintaining a Mac.

#### Option C: GitHub Actions macOS Runners (Best for Custom CI & `fastlane`)
- Run Xcode and `fastlane` directly in GitHub Actions using `runs-on: macos-15` (or `macos-latest`).
- Minimal workflow sketch:
  ```yaml
  jobs:
    ios-release:
      runs-on: macos-15
      steps:
        - uses: actions/checkout@v4
        - uses: ruby/setup-ruby@v1
          with:
            ruby-version: "3.3"
            bundler-cache: true
        - name: Build & Upload to TestFlight
          env:
            ASC_KEY_ID: ${{ secrets.ASC_KEY_ID }}
            ASC_ISSUER_ID: ${{ secrets.ASC_ISSUER_ID }}
            ASC_KEY_CONTENT: ${{ secrets.ASC_KEY_CONTENT }}
            MATCH_PASSWORD: ${{ secrets.MATCH_PASSWORD }}
          run: bundle exec fastlane ios beta
  ```
- Note: GitHub Actions macOS minutes have a higher billing multiplier than Linux runners — run lint/unit tests on `ubuntu-latest` and reserve `macos-*` jobs for iOS compilation, UI tests, and releases.
