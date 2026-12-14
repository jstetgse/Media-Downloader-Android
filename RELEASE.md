# android-v1.0.1 · 게시 전 검토용

- 소스 저장소와 배포 저장소 모두 release.json의 같은 태그를 사용합니다. 소스 저장소의 실제 고정 커밋을 먼저 확정합니다.
- 릴리스 설명에 [Android 소스](https://github.com/jstetgse/Media-Downloader-Android/tree/android-v1.0.1), [고지](https://github.com/jstetgse/Media-Downloader-Android/blob/android-v1.0.1/THIRD_PARTY_NOTICES.md), [대응 소스](https://github.com/jstetgse/Media-Downloader-Android/blob/android-v1.0.1/third-party/SOURCES.md)와 추가 파일의 직접 다운로드 경로를 제공합니다. 이 링크는 아직 게시되지 않았습니다.
- 승인 후에만 고정된 소스와 공개키로 github 변형을 만들고 개인용 1.0.0과 동일한 인증서인지 대조합니다. 버전 1.0.1, 코드 13, 패키지, 실제 내장 공개키를 확인합니다. 시험 공개키 빌드 사용을 금지합니다.
- [서명 준비와 복구 절차](SIGNING.md)를 따릅니다. PowerShell 7에서 scripts/prepare-release.ps1을 사용합니다. 실제 키의 생성, 서명, 공개는 각각 승인 후 진행합니다.
- 배포 파일은 Media-Downloader-Android-arm64.apk, android-update.json, android-update.json.sig입니다. github-release-request.json은 게시 요청 초안입니다. make_latest 값은 문자열 false로 유지합니다. APK 해시, 서명, 소스 커밋 및 버전 대응을 확인한 뒤 별도 승인까지 초안으로 유지합니다.
- 소스와 APK의 배포 조건은 별도로 확인합니다. APK 게시는 대응 소스와 필수 고지 확인 전까지 보류합니다.
