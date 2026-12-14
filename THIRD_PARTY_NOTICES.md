# 제3자 고지 · Android 1.0.1

직접 작성한 코드의 GPL-3.0-only 표기는 아래 제3자 저작물의 기존 허가와 저작권 표시를 대체하지 않습니다. 원문은 [licenses](licenses/)에 있습니다. 이 문서는 최종 배포 승인서가 아닙니다.

| 구성 | 원문 및 적용 범위 |
| --- | --- |
| youtubedl-android 0.18.1 library, common, ffmpeg | [GPLv3](licenses/youtubedl-android-0.18.1-LICENSE). 앱에서 직접 참조하는 래퍼를 포함해 Android 결합물은 GPLv3 기준으로 준비합니다. |
| FFmpeg·FFprobe 7.1.1 | [FFmpeg 고지](licenses/ffmpeg-7.1.1-LICENSE.md), GPLv3 적용 구성. LGPL 및 GPL 원문도 포함합니다. |
| x264, x265 | [x264](licenses/x264-COPYING), [x265](licenses/x265_4.1-COPYING). 검토한 x264 헤더 및 x265 배포문은 GPL 2판 또는 이후 판을 허용합니다. x264 후보와 실제 적용 소스의 관계는 미확정입니다. |
| WebP·SharpYUV | [저작권](licenses/libwebp-1.6.0-COPYING), [특허 조항](licenses/libwebp-1.6.0-PATENTS) |
| CPython 및 확장 | [Python](licenses/Python-3.12.11-LICENSE), [Mutagen](licenses/mutagen-1.47.0-COPYING), [PyCryptodomex](licenses/pycryptodomex-3.23.0-LICENSE.rst) |
| yt-dlp | [원문](licenses/yt-dlp-2026.11.23-LICENSE), [포함 코드](licenses/yt-dlp-2026.11.23-THIRD_PARTY_LICENSES.txt), [EJS](licenses/yt_dlp_ejs-0.8.0-LICENSE), [QuickJS 후보](licenses/quickjs-2025-04-26-LICENSE) |
| AndroidX, Kotlin, Media3, Room, Bouncy Castle 및 전이 모듈 | [Gradle 목록](third-party/github-runtime.tsv), [Bouncy Castle](licenses/BouncyCastle-1.84.txt). 표 마지막 열의 ID는 licenses/maven/ 아래 해당 ID의 txt 파일입니다. 빈 열은 별도 원문이 수집되지 않은 경우입니다. |
| Gradle Wrapper 및 Android NDK | Gradle-LICENSE, Gradle-NOTICE, NDK-r28c-NOTICE 및 NOTICE.toolchain은 도구 전체에 대한 참고 고지입니다. |

Gradle 목록은 githubRuntimeClasspath 해석 결과입니다. 플랫폼 모듈이 포함될 수 있고 로컬 AAR과 중첩된 네이티브 파일은 별도 대상입니다. Apache 2.0과 MIT 계열은 원문·고지를 유지하는 GPLv3 결합을 기준으로 검토했습니다. 개별 파일의 별도 조건을 우선합니다.

**배포 전 확인** · 패키지에 실제 포함되는 FFmpeg 전이 라이브러리, Python 번들, CA 인증서 묶음, EJS 및 JNI의 누락된 고지와 수정 자료를 확인해야 합니다. 브랜드 마크는 Android 리소스에 한해 GPL-3.0-only 공개 동의를 받았습니다. [그래픽 출처와 Google Material Icons 비교 결과](third-party/ARTWORK.md)를 참고하세요. 메뉴 아이콘은 Google Material Design Icons 4.0.0의 Apache-2.0 리소스로 교체했습니다. 헤더는 외부 원본 없이 ChatGPT로 생성했습니다. [대응 소스와 미확정 항목](third-party/SOURCES.md)
