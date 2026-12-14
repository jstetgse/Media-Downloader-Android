# Media Downloader Android

YouTube 및 YouTube Music 다운로드, 영구 대기열, 로컬 MP4·MP3 변환, HDR 처리와 커버 편집을 지원합니다. Android 10 이상 ARM64용입니다.

**1.0.1 소스** · 버전 코드 13 · io.github.jstetgse.mediadownloader · Room v4
이 소스에 서명 APK와 실사용 키는 포함되지 않습니다. 제3자 대응 소스 및 고지 검토가 끝나기 전에는 배포하지 마세요.

## 소스와 설치 파일

- 소스 저장소 [Media-Downloader-Android](https://github.com/jstetgse/Media-Downloader-Android) · 태그 android-v1.0.1
- 설치 파일 예정지 (게시 보류) [Media-Downloader-Releases](https://github.com/jstetgse/Media-Downloader-Releases/releases/tag/android-v1.0.1)
- 공개 후 최초 설치는 서명된 Media-Downloader-Android-arm64.apk를 사용합니다. 개인용 1.0.0에서 전환할 때는 같은 서명자의 상위 버전을 한 번 수동 설치합니다. 데이터 유지를 위해 기존 앱을 삭제하지 마세요.
- 이후 앱 업데이트는 Android 설치 승인을 거칩니다. yt-dlp 업데이트는 별도로 동작합니다. GitHub 계정과 토큰은 필요하지 않습니다.

## 수정 및 빌드

Windows x64, PowerShell 7, Python 3.11 이상, curl.exe, tar.exe 및 인터넷 연결이 필요합니다. 공백 없는 짧은 경로에서 실행하세요. Gradle 9.5.0, JDK 17, Android SDK 37.1, Build Tools 36.0.0, NDK 28.2.13676358, CMake 3.22.1을 사용합니다. 스크립트 검토 후 SDK 약관을 직접 확인하세요.

~~~powershell
.\scripts\setup-windows.ps1
.\scripts\build-native.ps1
$env:ANDROID_UPDATE_PUBLIC_KEY = (Get-Content -Raw .\update-public.b64).Trim()
.\scripts\build-github.ps1 -PublicKey $env:ANDROID_UPDATE_PUBLIC_KEY
~~~

같은 PowerShell 세션에서 실행합니다. 두 번째 명령은 기존 FFmpeg 0.18.1 AAR을 받아 WebP·x265와 C++ 런타임을 조립하고 실행 런처를 빌드합니다. FFmpeg 자체를 컴파일하지 않습니다. 로컬 도구·캐시와 생성된 AAR은 소스에 포함하지 않습니다. 앱 수정 시 app/src/main 내용을 편집한 후 마지막 명령을 반복합니다.

ANDROID_UPDATE_PUBLIC_KEY에는 빌드 대상의 Ed25519 공개키 원시 32바이트를 Base64로 인코딩해 설정합니다. 공식 빌드용 공개키는 update-public.b64입니다. 자체 빌드에는 본인 공개키를 사용하세요. 출력은 app/build/outputs/apk/github/app-github-unsigned.apk입니다. 기본 debug 또는 personal 변형은 1.0.1 배포 대상이 아닙니다.

독립 시험은 별도 기기 또는 사용자 프로필에서 진행하세요. Build Tools의 zipalign으로 정렬을 확인하고 apksigner sign --ks <본인_키스토어> --out local.apk <미서명_APK> 실행 후 apksigner verify --verbose local.apk 및 adb install local.apk를 사용합니다. 비밀번호는 명령행에 넣지 마세요. 자체 키로 서명한 APK는 공식 설치본에 덮어쓸 수 없습니다.

## 라이선스

직접 작성한 Android 코드와 빌드 스크립트는 [GPL-3.0-only](LICENSE)입니다. 제3자 코드와 자료의 권리는 원저작자에게 있으며 각 원문을 따릅니다. [제3자 고지](THIRD_PARTY_NOTICES.md)와 [대응 소스 안내](third-party/SOURCES.md)를 확인하세요.
