// SPDX-License-Identifier: GPL-3.0-only
import { createPrivateKey, createPublicKey, sign, verify } from 'node:crypto'

export function signManifest(bytes, pem, passphrase, expected) {
  try {
    if (!Buffer.isBuffer(passphrase) || !passphrase.length || passphrase.length > 1024 ||
        !/^-----BEGIN ENCRYPTED PRIVATE KEY-----\r?\n[A-Za-z0-9+/=\r\n]+\r?\n-----END ENCRYPTED PRIVATE KEY-----\s*$/.test(pem.toString('ascii'))) {
      throw new Error('암호화된 PKCS#8 PEM과 암호가 필요합니다.')
    }
    let key
    try {
      key = createPrivateKey({key: pem, format: 'pem', passphrase})
    } catch {
      throw new Error('개인키 또는 암호를 확인하세요.')
    }
    if (key.asymmetricKeyType !== 'ed25519') throw new Error('Ed25519 키가 필요합니다.')
    const pub = createPublicKey(key)
    const raw = Buffer.from(pub.export({format:'jwk'}).x, 'base64url')
    if (raw.length !== 32 || raw.toString('base64') !== expected) throw new Error('업데이트 공개키 불일치')
    const sig = sign(null, bytes, key)
    if (sig.length !== 64 || !verify(null, bytes, pub, sig)) throw new Error('서명 검증 실패')
    return sig
  } finally {
    passphrase.fill(0)
  }
}

export async function readSecret(input) {
  if (input.isTTY) throw new Error('prepare-release.ps1의 보안 입력을 사용하세요.')
  const secret = Buffer.alloc(1024)
  let size = 0
  try {
    for await (const data of input) {
      try {
        if (size + data.length > secret.length) throw new Error('암호 입력 길이 초과')
        size += data.copy(secret, size)
      } finally { data.fill(0) }
    }
    return Buffer.from(secret.subarray(0, size))
  } finally { secret.fill(0) }
}
