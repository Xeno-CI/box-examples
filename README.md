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

XenoBox sends the folder to a real Mac, builds it, runs the tests and returns the log, the test result with file and line, and screenshots. Your first GitHub sign-in adds $10 of credit, valid for 1 year. iOS build and test time is $0.05 per minute, charged by the second ([pricing](https://docs.xenobox.dev/reference/pricing)).

## From GitHub Actions

Run `box ci init` in your own app folder: it writes `.github/workflows/box.yml`, where Linux steps stay on GitHub's runners and only the iOS build and test run on a box Mac. Then `box ci connect OWNER/NAME` lets that repository's workflow build, paid from the GitHub organization that owns it ([guide](https://docs.xenobox.dev/ci/github)). This repository has no workflow of its own; build its folders with the commands above.

## Guides

- [Move an iOS workflow off `macos-latest`](MIGRATE.md)
- [Build an iOS app on Windows](https://docs.xenobox.dev/guides/build-ios-app-on-windows)
- [Flutter iOS from Windows](https://docs.xenobox.dev/guides/flutter-ios-from-windows)
- [Expo iOS without EAS](https://docs.xenobox.dev/guides/expo-ios-without-eas)
- [React Native iOS without a Mac](https://docs.xenobox.dev/guides/react-native-ios-without-mac)
- [Capacitor iOS without a Mac](https://docs.xenobox.dev/guides/capacitor-ios-without-mac)
- [Agent plugins and MCP server](https://github.com/Xeno-CI/box-cli)

MIT licensed.
