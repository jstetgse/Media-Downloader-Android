# 업데이트 매니페스트 서명 준비

공식 공개키는 update-public.b64에 있습니다. 기존 키를 덮어쓰지 마세요. 이 문서는 절차만 설명합니다. APK 인증서와 업데이트용 Ed25519 키는 별도입니다.

1. 생성 승인 후 저장소·동기화·배포 폴더 밖의 사용자 전용 디렉터리에서 OpenSSL 3의 genpkey -algorithm ED25519 -aes-256-cbc -out update-private.pem 명령을 사용합니다. 기존 키 파일이 있으면 중단합니다. 암호는 대화식으로 입력하고 별도 암호 관리자에 보관합니다. 암호화된 PKCS#8 PEM만 보관하며 암호와 개인키를 Git이나 외부 서비스에 올리지 않습니다.
2. openssl pkey -in update-private.pem -pubout -out update-public.pem 으로 공개키를 추출합니다. Node.js createPublicKey로 읽고 JWK의 kty=OKP, crv=Ed25519를 확인한 뒤 x를 Base64url로 디코딩합니다. 이 32바이트를 표준 Base64로 다시 인코딩해 ANDROID_UPDATE_PUBLIC_KEY에 설정합니다. 공개키 원시 바이트의 SHA-256 지문도 보관합니다. 이 환경 변수에는 공개키만 허용합니다.
3. 암호화된 키 파일을 별도 접근 제한 로컬 백업 위치에 복사한 뒤 백업에서 다시 얻은 공개키의 지문이 같은지 확인합니다. 백업과 암호는 분리합니다. 외부 복사는 별도 승인 후에만 합니다. 복구 시 공개키 지문과 기존 APK에 포함한 값을 모두 대조하며 불일치 시 배포를 중단합니다.
4. 승인된 키로 빌드한 APK의 내장 공개키, 앱 ID, 버전, 기존 APK 서명 인증서를 독립적으로 확인합니다. 매니페스트 도구는 환경 변수와 키의 일치를 확인하며 APK 내부의 공개키 추출을 대신하지 않습니다.
5. 승인된 서명 APK가 있을 때만 PowerShell 7, Node.js 22 이상 및 ANDROID_HOME을 준비하고 아래 명령을 사용합니다. KeyFile과 OutputDir은 소스 외부 절대 경로를 사용합니다. 출력 폴더는 새 경로여야 합니다.

~~~powershell
.\scripts\prepare-release.ps1 -Apk $signedApk -OutputDir $newOutput -KeyFile $encryptedKey
~~~

Read-Host의 보안 입력을 통해 암호를 입력합니다. Node.js에 표준 입력 파이프로 전달하며 명령행, 환경 변수, 로그에 암호를 넣지 않습니다. Ed25519 서명이 64바이트이며 검증이 성공해야 새 폴더에 파일을 씁니다. 실패한 출력은 게시하지 않습니다. 오직 RELEASE.md에 명시된 배포 파일만 사용합니다.
