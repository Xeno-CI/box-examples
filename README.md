# 맥 없이 iOS 앱 빌드하고 테스트하기: XenoBox 예제

Windows나 Linux에서 [XenoBox](https://xenobox.dev/?ref=gh-examples-readme)로 iOS 빌드와 테스트를 돌려 보는 작은 앱 다섯 개(SwiftUI, Flutter, Expo, React Native, Capacitor)예요. 폴더마다 평범한 프로젝트이고, 프레임워크 폴더는 각 프레임워크의 생성기로 만들었어요. box 전용 설정은 없어요.

| 폴더 | 프레임워크 | 한 줄 |
| --- | --- | --- |
| [`swift/`](swift) | SwiftUI, 의존성 없음(가장 빠름) | `cd swift && box test --platform ios` |
| [`flutter/`](flutter) | Flutter | `cd flutter && box test --platform ios` |
| [`expo/`](expo) | Expo(EAS 계정 없이) | `cd expo && box screenshot --platform ios out.png` |
| [`react-native/`](react-native) | React Native | `cd react-native && box build --platform ios` |
| [`capacitor/`](capacitor) | Capacitor | `cd capacitor && box build --platform ios` |

## 하나 돌려 보기

```bash
curl -fsSL https://xenobox.dev/install.sh | sh   # Windows: irm https://xenobox.dev/install.ps1 | iex
box login                                       # GitHub로 로그인
cd flutter
box test --platform ios
```

XenoBox는 폴더를 실제 Mac으로 보내 빌드하고 테스트를 돌린 뒤 로그, 파일과 줄이 붙은 테스트 결과, 스크린샷을 돌려줘요. 요금은 선불 잔액에서 분당 $0.025, 초 단위로 나가요. 충전은 $5부터이고 무료 크레딧은 없어요([요금](https://docs.xenobox.dev/reference/pricing)).

## GitHub Actions에서 쓰기

[`.github/workflows/ios.yml`](.github/workflows/ios.yml)은 `runs-on` 한 줄로 Capacitor 앱과 SwiftUI 앱의 iOS 빌드를 XenoBox Mac에서 돌려요.

```yaml
runs-on: xenobox-macos-latest
```

먼저 [xenobox.dev](https://xenobox.dev)에 GitHub로 로그인하고, 저장소 주인에 맞는 앱을 설치한 뒤 [사용량 페이지](https://xenobox.dev/usage)에서 잔액을 $5부터 충전하세요.

| 저장소 주인 | 설치할 앱 |
| --- | --- |
| 내 개인 계정 | [XenoBox Personal](https://github.com/apps/xenoci-with-personal/installations/new) |
| GitHub 조직 | [xenobox.dev](https://github.com/apps/xenobox-dev/installations/new)(조직 오너가 설치) |

잔액은 사람마다 하나(통합 지갑)라 개인 계정과 조직 저장소가 같이 써요. 이 워크플로는 손으로 시작할 때만 돌아서, 이 저장소를 포크해도 잡이 쌓이지 않아요([안내](https://docs.xenobox.dev/quickstart)).

## 안내

- [`macos-latest` 잡을 XenoBox로 옮기기](MIGRATE.md)
- [Windows에서 iOS 앱 빌드하기](https://docs.xenobox.dev/guides/build-ios-app-on-windows)
- [Windows에서 Flutter iOS 앱 테스트하기](https://docs.xenobox.dev/guides/flutter-ios-from-windows)
- [EAS 없이 Expo iOS 빌드하기](https://docs.xenobox.dev/guides/expo-ios-without-eas)
- [Mac 없이 React Native iOS 앱 빌드하기](https://docs.xenobox.dev/guides/react-native-ios-without-mac)
- [Mac 없이 Capacitor iOS 앱 빌드하기](https://docs.xenobox.dev/guides/capacitor-ios-without-mac)
- [에이전트 플러그인과 MCP 서버](https://github.com/Xeno-CI/box-cli)

## English

Five small apps that build and test for iOS from Windows or Linux with XenoBox. In GitHub Actions, install the XenoBox Personal app (personal account) or the xenobox.dev app (organization), top up from $5 on xenobox.dev/usage, and set `runs-on: xenobox-macos-latest`. Mac time is $0.025 a minute, billed by the second from a prepaid balance; there is no free credit.

MIT 라이선스.
