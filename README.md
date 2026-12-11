# Build and test iOS apps without a Mac: examples for box

Four small apps (Flutter, Expo, React Native, Capacitor) that build and test for iOS from Windows or Linux with [box](https://xenobox.dev/?ref=gh-examples-readme). Each folder is a plain project made by the framework's own generator. Nothing in them is specific to box.

| Folder | Framework | One line |
| --- | --- | --- |
| [`flutter/`](flutter) | Flutter | `cd flutter && box test --platform ios` |
| [`expo/`](expo) | Expo (no EAS account) | `cd expo && box screenshot --platform ios out.png` |
| [`react-native/`](react-native) | React Native | `cd react-native && box build --platform ios` |
| [`capacitor/`](capacitor) | Capacitor | `cd capacitor && box build --platform ios` |

## Try one

Install box. On Windows, in PowerShell:

```powershell
irm https://xenobox.dev/install.ps1 | iex
```

On macOS or Linux:

```bash
curl -fsSL https://xenobox.dev/install.sh | sh
```

Then sign in, pick the GitHub organization that pays, and build:

```bash
box login                    # GitHub sign-in
box org use <organization>   # box bills a GitHub organization you belong to; box org list shows them
cd flutter
box test --platform ios
```

box sends the folder to a real Mac, builds it, runs the tests and returns the log, the test result with file and line, and screenshots. Your first GitHub sign-in adds $10 of credit, valid for 1 year. Mac time is $0.05 per minute, charged by the second with no one-minute minimum ([pricing](https://docs.xenobox.dev/reference/pricing)). If you are in no GitHub organization yet, create a free one first: box never bills a personal account.

## From GitHub Actions

[`.github/workflows/ios.yml`](.github/workflows/ios.yml) runs the Capacitor app's iOS build on a XenoCI Mac with one line:

```yaml
runs-on: xenoci
```

Install the XenoCI GitHub App on your organization first ([Mac runner guide](https://docs.xenobox.dev/ios/mac-runner)). The workflow only runs when started by hand, so forks of this repository do not queue jobs.

## Guides

- [Move an iOS workflow off `macos-latest`](MIGRATE.md)
- [Build an iOS app on Windows](https://docs.xenobox.dev/guides/build-ios-app-on-windows)
- [Flutter iOS from Windows](https://docs.xenobox.dev/guides/flutter-ios-from-windows)
- [Expo iOS without EAS](https://docs.xenobox.dev/guides/expo-ios-without-eas)
- [React Native iOS without a Mac](https://docs.xenobox.dev/guides/react-native-ios-without-mac)
- [Capacitor iOS without a Mac](https://docs.xenobox.dev/guides/capacitor-ios-without-mac)
- [Agent plugins and MCP server](https://github.com/Xeno-CI/box-cli)

MIT licensed.
