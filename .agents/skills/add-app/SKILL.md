---
name: add-app
description: badugisoft/homebrew-tap에 새로운 macOS 앱(Cask) 또는 CLI 도구(Formula)를 등록하고 대상 프로젝트의 릴리즈 워크플로우를 연동할 때 사용합니다.
---

# Homebrew Tap에 새 앱 추가

이 스킬은 `badugisoft/homebrew-tap`에 새 앱(Cask 또는 Formula)을 추가하고, 대상 저장소의 GitHub Actions 릴리즈 자동화를 연동하는 절차를 안내합니다.

## 절차

### 1. 대상 프로젝트 정보 수집
사용자가 추가할 프로젝트(예: `poppage`)를 지정하면 다음을 확인합니다.

1. **Git 상태 및 최신 릴리즈 확인**:
   ```bash
   git -C /Users/badugiss/work/badugisoft/<repo> fetch
   gh release list -R badugisoft/<repo> --limit 5
   gh release view <TAG> -R badugisoft/<repo> --json assets --jq '.assets[] | {name, digest, url}'
   ```
2. **번들 및 메타데이터 확인**:
   - `Resources/Info.plist` (또는 프로젝트 설정):
     - `.app` 이름 (`CFBundleName` / 빌드 산출물명)
     - `CFBundleIdentifier` (예: `com.badugisoft.<name>`)
     - `LSMinimumSystemVersion` (예: `14.0` → `:sonoma`, `13.0` → `:ventura`)
   - `README.md`: 한 줄 설명(`desc`) 및 홈페이지 URL 확인

### 2. `homebrew-tap`에 Cask 또는 Formula 추가
- **Cask (`Casks/<name>.rb`)**:
  - 기존 Cask(`Casks/gtv-remote.rb`, `Casks/antigravity-quota.rb`) 형식을 따릅니다.
  - `.github/workflows/update-tap.yml`의 정규식 치환(`version "..."`, `sha256 "..."`)과 호환되도록 반드시 큰따옴표(`"..."`)를 사용합니다.
  - `version`에는 `v` 접두사를 제외한 버전 문자열만 넣습니다.
  - `sha256`은 릴리즈 `.zip` 에셋의 SHA-256 해시를 넣습니다.
- **Formula (`Formula/<name>.rb`)**:
  - CLI 도구인 경우 `Formula/<name>.rb`에 작성합니다.

### 3. `homebrew-tap/README.md` 업데이트
`README.md`의 해당 섹션(`### Casks (macOS Apps)` 등)에 앱 설명과 `brew install --cask <name>`(또는 `brew install <name>`) 명령을 추가합니다.

### 4. 대상 프로젝트 릴리즈 워크플로우 연동 (사용자 확인 후 진행)
대상 프로젝트의 `.github/workflows/release.yml`에서 GitHub Release 생성 직후 단계에 `Update Homebrew Tap` 스텝을 추가할지 사용자에게 확인합니다.

```yaml
      - name: Update Homebrew Tap
        env:
          GH_TOKEN: ${{ secrets.HOMEBREW_TAP_TOKEN }}
          VERSION: ${{ steps.version.outputs.version }}
        run: |
          SHA256=$(shasum -a 256 "dist/<AssetName>-${VERSION}-macOS.zip" | awk '{print $1}')
          gh api repos/badugisoft/homebrew-tap/dispatches \
            -f event_type=update-tap \
            -f "client_payload[kind]=cask" \
            -f "client_payload[name]=<name>" \
            -f "client_payload[version]=$VERSION" \
            -f "client_payload[sha256]=$SHA256"
```

- 대상 프로젝트 저장소의 `Settings → Secrets and variables → Actions`에 `HOMEBREW_TAP_TOKEN` 시크릿이 등록되어 있어야 함을 안내합니다.

### 5. 커밋 및 푸시
`homebrew-tap` 및 대상 프로젝트의 변경 사항을 커밋·푸시하기 전에 반드시 사용자에게 승인을 받습니다.
