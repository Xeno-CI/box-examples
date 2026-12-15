# Build and test iOS apps without a Mac: examples for box

Five small apps (SwiftUI, Flutter, Expo, React Native, Capacitor) that build and test for iOS from Windows or Linux with [XenoBox](https://xenobox.dev/?ref=gh-examples-readme). Each folder is a plain project; the framework folders were made by the framework's own generator. Nothing in them is specific to box.

| Folder | Framework | One line |
| --- | --- | --- |
| [`swift/`](swift) | SwiftUI, no dependencies (fastest) | `cd swift && box test --platform ios` |
| [`flutter/`](flutter) | Flutter | `cd flutter && box test --platform ios` |
| [`expo/`](expo) | Expo (no EAS account) | `cd expo && box screenshot --platform ios out.png` |
| [`react-native/`](react-native) | React Native | `cd react-native && box build --platform ios` |
| [`capacitor/`](capacitor) | Capacitor | `cd capacitor && box build --platform ios` |

## Try one

```bash
curl -fsSL https://xenobox.dev/install.sh | sh   # Windows and other installs: docs.xenobox.dev
box login                                       # GitHub sign-in
cd flutter
box test --platform ios
```

XenoBox sends the folder to a real Mac, builds it, runs the tests and returns the log, the test result with file and line, and screenshots. Jobs bill the GitHub organization's prepaid balance at $0.025 a minute, by the second; top-ups start at $5 and there is no free credit ([pricing](https://docs.xenobox.dev/reference/pricing)).

## From GitHub Actions

[`.github/workflows/ios.yml`](.github/workflows/ios.yml) runs the Capacitor app's iOS build on a box Mac with one line:

```yaml
runs-on: xenobox
```

Install the [XenoBox GitHub App](https://github.com/apps/xenobox-dev/installations/new) on the GitHub organization that owns the repository and top up its balance on [xenobox.dev/usage](https://xenobox.dev/usage) ([guide](https://docs.xenobox.dev/ios/mac-runner)). The workflow starts only by hand, so forks do not queue jobs.

## Guides

- [Move an iOS workflow off `macos-latest`](MIGRATE.md)
- [Build an iOS app on Windows](https://docs.xenobox.dev/guides/build-ios-app-on-windows)
- [Flutter iOS from Windows](https://docs.xenobox.dev/guides/flutter-ios-from-windows)
- [Expo iOS without EAS](https://docs.xenobox.dev/guides/expo-ios-without-eas)
- [React Native iOS without a Mac](https://docs.xenobox.dev/guides/react-native-ios-without-mac)
- [Capacitor iOS without a Mac](https://docs.xenobox.dev/guides/capacitor-ios-without-mac)
- [Agent plugins and MCP server](https://github.com/Xeno-CI/box-cli)

MIT licensed.
