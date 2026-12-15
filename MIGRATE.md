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
    runs-on: xenobox
    steps:
      - uses: actions/checkout@v4
      - run: xcodebuild -scheme App -destination 'platform=iOS Simulator,name=iPhone 16' test
```

`runs-on: [self-hosted, xenobox]` works too. Jobs with any other label are left for other runners, so your Linux and Android jobs do not move.

## Steps

1. Sign in on [xenobox.dev](https://xenobox.dev) with GitHub and install the [XenoBox GitHub App](https://github.com/apps/xenobox-dev/installations/new) on the GitHub organization that owns the repository. Pick the repositories and press Install. An organization owner does this once. There is no OIDC, secret or token to set up ([guide](https://docs.xenobox.dev/ios/mac-runner)).

2. Top up the organization's balance from $5 on [xenobox.dev/usage](https://xenobox.dev/usage). A job that starts while the balance is $0 waits on GitHub until you top up.

3. Change `runs-on: macos-latest` (or `macos-14`, `macos-15`) to `runs-on: xenobox` in the iOS job and push.

4. Watch the job on GitHub as usual. Its cost per job is on [xenobox.dev/usage](https://xenobox.dev/usage).

## Framework notes

The examples in this repository show the setup steps each framework needs before `xcodebuild`:

| Framework | Steps before the build | Example |
| --- | --- | --- |
| Flutter | `subosito/flutter-action`, `flutter pub get`, `flutter test`, `flutter build ios --simulator --debug` | [Xeno-CI/flutter-ios-without-mac](https://github.com/Xeno-CI/flutter-ios-without-mac) |
| Expo | `npm install`, `npx expo prebuild --platform ios --no-install`, `pod install` in `ios/` | [Xeno-CI/expo-ios-without-mac](https://github.com/Xeno-CI/expo-ios-without-mac) |
| React Native | `npm install`, `bundle install` and `bundle exec pod install` in `ios/` | [Xeno-CI/react-native-ios-without-mac](https://github.com/Xeno-CI/react-native-ios-without-mac) |
| Capacitor | `npm ci`, `npx cap sync ios` | [`.github/workflows/ios.yml`](.github/workflows/ios.yml) |

## Cost

Mac time on XenoBox is $0.025 a minute, billed by the second from the organization's prepaid balance; there is no free credit ([pricing](https://docs.xenobox.dev/reference/pricing)). GitHub bills its hosted macOS runners at 10 times the Linux per-minute rate ([GitHub Actions billing](https://docs.github.com/billing/managing-billing-for-github-actions)).

## Going back

Change `runs-on` back to `macos-latest`. To stop using XenoBox, uninstall the XenoBox app from the organization in GitHub settings. Jobs that still ask for `xenobox` stay queued on GitHub until you install it again or change `runs-on`.
