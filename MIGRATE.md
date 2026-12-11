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

1. Install box and sign in with GitHub:

   ```bash
   curl -fsSL https://xenobox.dev/install.sh | sh   # Windows and other installs: docs.xenobox.dev
   box login
   ```

2. Connect the account that owns the repository:

   ```bash
   box ci connect --org        # an organization
   box ci connect --personal   # a personal account
   ```

   box prints a GitHub install link. Pick the account and the repositories and press Install. The app registers a runner for each job. It cannot read or change your code, pull requests or workflow files ([permissions](https://docs.xenobox.dev/ci/github)).

3. Change `runs-on: macos-latest` (or `macos-14`, `macos-15`) to `runs-on: xenoci` in the iOS job and push.

4. Watch it:

   ```bash
   box ci jobs
   box ci logs <job id> --follow
   ```

## Framework notes

The examples in this repository show the setup steps each framework needs before `xcodebuild`:

| Framework | Steps before the build | Example |
| --- | --- | --- |
| Flutter | `subosito/flutter-action`, `flutter pub get`, `flutter test`, `flutter build ios --simulator --debug` | [Xeno-CI/flutter-ios-without-mac](https://github.com/Xeno-CI/flutter-ios-without-mac) |
| Expo | `npm install`, `npx expo prebuild --platform ios --no-install`, `pod install` in `ios/` | [Xeno-CI/expo-ios-without-mac](https://github.com/Xeno-CI/expo-ios-without-mac) |
| React Native | `npm install`, `bundle install` and `bundle exec pod install` in `ios/` | [Xeno-CI/react-native-ios-without-mac](https://github.com/Xeno-CI/react-native-ios-without-mac) |
| Capacitor | `npm ci`, `npx cap sync ios` | [`.github/workflows/ios.yml`](.github/workflows/ios.yml) |

## Cost

iOS build and test time on box is $0.05 per started minute ([pricing](https://docs.xenobox.dev/reference/pricing)). Your first GitHub sign-in adds $10 of credit, valid for 1 year. GitHub bills its hosted macOS runners at 10 times the Linux per-minute rate ([GitHub Actions billing](https://docs.github.com/billing/managing-billing-for-github-actions)).

## Going back

Change `runs-on` back to `macos-latest`. To remove the app from the account, run `box ci disconnect <account name>`. Jobs that still ask for `xenoci` stay queued on GitHub until you connect again or change `runs-on`.
