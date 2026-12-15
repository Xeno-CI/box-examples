# `macos-latest` iOS 잡을 XenoBox로 옮기기

GitHub 호스트 macOS 러너에서 iOS 앱을 빌드하는 워크플로라면 한 줄만 바꿔 그 잡을 XenoBox Mac으로 옮길 수 있어요. 잡의 단계는 그대로예요.

## 바꾸기 전

```yaml
jobs:
  ios:
    runs-on: macos-latest
    steps:
      - uses: actions/checkout@v4
      - run: xcodebuild -scheme App -destination 'platform=iOS Simulator,name=iPhone 16' test
```

## 바꾼 뒤

```yaml
jobs:
  ios:
    runs-on: xenobox-macos-latest
    steps:
      - uses: actions/checkout@v4
      - run: xcodebuild -scheme App -destination 'platform=iOS Simulator,name=iPhone 16' test
```

다른 라벨을 쓰는 잡은 다른 러너에 남으니 Linux, Android 잡은 옮겨지지 않아요. 옛 라벨 `xenoci`, `xenobox`도 아직 돌지만 새 워크플로에는 `xenobox-macos-latest`를 쓰세요.

## 단계

1. [xenobox.dev](https://xenobox.dev)에 GitHub로 로그인하고 저장소 주인에 맞는 앱을 설치해요. 설치할 때 저장소를 고르고 Install을 누르면 돼요. OIDC, 시크릿, 토큰은 설정하지 않아요.

   | 저장소 주인 | 설치할 앱 |
   | --- | --- |
   | 내 개인 계정 | [XenoBox Personal](https://github.com/apps/xenoci-with-personal/installations/new) |
   | GitHub 조직 | [xenobox.dev](https://github.com/apps/xenobox-dev/installations/new)(조직 오너가 한 번 설치) |

2. [사용량 페이지](https://xenobox.dev/usage)에서 잔액을 $5부터 충전해요. 국내 카드로 선불 충전하고, 구독과 자동 결제는 없어요. 잔액이 $0일 때 시작한 잡은 충전할 때까지 GitHub에서 기다려요.

3. iOS 잡의 `runs-on: macos-latest`(또는 `macos-15`, `macos-26`)를 `runs-on: xenobox-macos-latest`로 바꾸고 push해요. `macos-14`, `macos-13`과 `-intel` 라벨은 그대로 두세요([라벨 표](https://docs.xenobox.dev/quickstart)).

4. 잡은 평소처럼 GitHub에서 보면 돼요. 잡마다 든 금액은 [사용량 페이지](https://xenobox.dev/usage)에 나와요.

## 프레임워크별 메모

이 저장소의 예제는 각 프레임워크가 `xcodebuild` 전에 필요한 단계를 보여줘요.

| 프레임워크 | 빌드 전 단계 | 예제 |
| --- | --- | --- |
| Flutter | `subosito/flutter-action`, `flutter pub get`, `flutter test`, `flutter build ios --simulator --debug` | [Xeno-CI/flutter-ios-without-mac](https://github.com/Xeno-CI/flutter-ios-without-mac) |
| Expo | `npm install`, `npx expo prebuild --platform ios --no-install`, `ios/`에서 `pod install` | [Xeno-CI/expo-ios-without-mac](https://github.com/Xeno-CI/expo-ios-without-mac) |
| React Native | `npm install`, `ios/`에서 `bundle install`과 `bundle exec pod install` | [Xeno-CI/react-native-ios-without-mac](https://github.com/Xeno-CI/react-native-ios-without-mac) |
| Capacitor | `npm ci`, `npx cap sync ios` | [`.github/workflows/ios.yml`](.github/workflows/ios.yml) |

## 요금

XenoBox Mac 시간은 선불 잔액에서 분당 $0.025, 초 단위로 청구돼요. 무료 크레딧은 없어요([요금](https://docs.xenobox.dev/reference/pricing)). GitHub는 호스트 macOS 러너를 Linux 분당 요금의 10배로 청구해요([GitHub Actions 요금](https://docs.github.com/billing/managing-billing-for-github-actions)).

## 되돌리기

`runs-on`을 `macos-latest`로 되돌리면 끝이에요. XenoBox를 그만 쓰려면 GitHub 설정에서 앱을 제거하세요. `xenobox-macos-latest`를 요청한 잡은 앱을 다시 설치하거나 `runs-on`을 바꿀 때까지 GitHub에서 기다려요.
