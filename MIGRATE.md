# Move an iOS workflow off `macos-latest`

If your workflow builds an iOS app on a GitHub-hosted macOS runner, you can move that job to a box Mac by changing one line. The steps in the job stay the same.

## Before

```yaml
jobs:
  ios:
    runs-on: macos-latest
    steps:
      - uses: actions/checkout@v4
      - run: xcodebuild -scheme App -destination 'platform=iOS Simulator,name=iPhone 16' test
```

## After

```yaml
jobs:
  ios:
    runs-on: xenoci
    steps:
      - uses: actions/checkout@v4
      - run: xcodebuild -scheme App -destination 'platform=iOS Simulator,name=iPhone 16' test
```

`runs-on: [self-hosted, xenoci]` works too. Jobs with any other label are left for other runners, so your Linux and Android jobs do not move.

## Steps

1. Install the XenoCI GitHub App on the GitHub organization that owns the repository: sign in at [xenobox.dev](https://xenobox.dev) with GitHub, pick the organization, then open [github.com/apps/xenoci-with-organizations](https://github.com/apps/xenoci-with-organizations/installations/new), pick the same organization and choose the repositories. Its balance pays for the jobs. The app registers a runner for each job ([Mac runner guide](https://docs.xenobox.dev/ios/mac-runner)).

2. Change `runs-on: macos-latest` (or `macos-15`) to `runs-on: xenoci` in the iOS job and push. Jobs on GitHub's Intel runners (`macos-*-intel`, `macos-*-large`) and on macOS older than 15 stay where they are: XenoCI Macs are Apple silicon with the current macOS.

3. Watch the run on GitHub as before. The account page at [xenobox.dev](https://xenobox.dev) lists the latest runner jobs with what each one cost.

## Framework notes

The examples in this repository show the setup steps each framework needs before `xcodebuild`:

| Framework | Steps before the build | Example |
| --- | --- | --- |
| Flutter | `subosito/flutter-action`, `flutter pub get`, `flutter test`, `flutter build ios --simulator --debug` | [Xeno-CI/flutter-ios-without-mac](https://github.com/Xeno-CI/flutter-ios-without-mac) |
| Expo | `npm install`, `npx expo prebuild --platform ios --no-install`, `pod install` in `ios/` | [Xeno-CI/expo-ios-without-mac](https://github.com/Xeno-CI/expo-ios-without-mac) |
| React Native | `npm install`, `bundle install` and `bundle exec pod install` in `ios/` | [Xeno-CI/react-native-ios-without-mac](https://github.com/Xeno-CI/react-native-ios-without-mac) |
| Capacitor | `npm ci`, `npx cap sync ios` | [`.github/workflows/ios.yml`](.github/workflows/ios.yml) |

## Cost

Mac time on XenoCI is $0.05 per minute, charged by the second with no one-minute minimum; time waiting in the queue is not billed ([pricing](https://docs.xenobox.dev/reference/pricing)). Your first GitHub sign-in adds $10 of credit, valid for 1 year. GitHub bills its hosted macOS runners at 10 times the Linux per-minute rate ([GitHub Actions billing](https://docs.github.com/billing/managing-billing-for-github-actions)).

## Going back

Change `runs-on` back to `macos-latest`. To stop XenoCI from taking jobs, uninstall the XenoCI GitHub App from the organization (GitHub: Settings, GitHub Apps). Jobs that still ask for `xenoci` stay queued on GitHub until you install it again or change `runs-on`.
