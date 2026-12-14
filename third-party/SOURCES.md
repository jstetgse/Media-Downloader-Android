# 1.0.1 대응 소스 안내 · 검토본

## 이 프로젝트의 입력

- Android 코드, 리소스, Room 스키마 및 실행 런처는 app/에 있습니다. 버전 입력은 release.json, 의존성 및 yt-dlp 고정값은 app/build.gradle.kts에 있습니다.
- [youtubedl-android 0.18.1](https://github.com/yausername/youtubedl-android/tree/d725d5c9a18c3a99a13ee0308bf78275dc310760)의 library, common 및 ffmpeg를 사용합니다. [상위 AAR 제작 설명](https://github.com/yausername/youtubedl-android/blob/0.18.1/BUILD_FFMPEG.md)을 참고하세요.
- [x265 4.1](https://downloads.videolan.org/pub/videolan/x265/x265_4.1.tar.gz), [WebP·SharpYUV 1.6.0](https://storage.googleapis.com/downloads.webmproject.org/releases/webp/libwebp-1.6.0.tar.gz)는 scripts/build-native.ps1의 URL·해시·Android 패치와 Main8/Main10 옵션이 기준입니다. scripts/repack-ffmpeg.py가 위 라이브러리와 NDK r28c 런타임을 조립합니다. 후보표의 WebP 원본을 대신 쓰지 않습니다.
- [yt-dlp 2026.11.23](https://github.com/yt-dlp/yt-dlp/tree/2026.11.23), [EJS 0.8.0](https://pypi.org/project/yt-dlp-ejs/0.8.0/), [Mutagen 1.47.0](https://github.com/quodlibet/mutagen/tree/release-1.47.0), [PyCryptodomex 3.23.0](https://pypi.org/project/pycryptodomex/3.23.0/), [QuickJS 원본 후보](https://bellard.org/quickjs/quickjs-2025-04-26.tar.xz). 앱 내 업데이트 이후의 엔진은 최초 번들과 버전이 다를 수 있습니다.

## 아직 확정되지 않은 부분

[후보 71건](termux-candidates.tsv)은 [Sieve 자료 2부](https://github.com/Massivemiike/sieve-android/blob/9058614e4693f36d2f7fe305161783f35bbfce8b/licenses/FFMPEG_SOURCE.txt)의 URL·해시와 [Termux 패키지 디렉터리](https://github.com/termux/termux-packages/tree/8ddd9a7fc8e06330545487d81bb7591cb40f1aa6/packages)의 상대 경로입니다. 경로의 build.sh와 같은 폴더의 패치가 후보입니다. Sieve의 자체 FFmpeg나 브라우저 모듈은 대상이 아닙니다.

- FFmpeg 7.1.1, FFprobe, x264 및 관련 라이브러리에 적용된 수정과 조립 스크립트가 이 후보에 모두 포함되는지 미확정입니다.
- CPython 3.12.11-1의 배포본 변경 사항과 Python 번들의 Readline·History, GDBM, Mutagen 등 적용 대상의 패치·설치 자료 및 실제 번들 고지를 확인해야 합니다.
- 외부 링크만으로 확인할 수 없는 소스와 패치는 확보 후 함께 제공합니다. 이 목록만으로 대응 소스 제공을 완료하지 않았습니다.

## 게시 시 확인

각 APK 옆에 같은 태그의 소스 커밋 고정 링크, 추가 대응 소스 및 고지 링크를 명시합니다. 무료 비로그인 접근과 링크 유지를 확인합니다. 서명 키나 서비스 계정은 제공하지 않습니다.
