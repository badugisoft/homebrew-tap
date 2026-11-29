# 새 앱(프로젝트) 추가 가이드

`badugisoft/homebrew-tap`에 새로운 macOS 앱(Cask) 또는 CLI 도구(Formula)를 등록하고, 릴리즈 시 자동으로 Tap이 업데이트되도록 연동하는 절차입니다.

---

## 1. 사전 확인

대상 프로젝트 저장소에서 다음 정보를 확인합니다.

- **프로젝트/저장소 이름**: 예) `poppage` (`https://github.com/badugisoft/poppage`)
- **최신 GitHub Release 태그 및 에셋**:
  ```bash
  gh release view <TAG> -R badugisoft/<repo> --json assets --jq '.assets[] | {name, digest, url}'
  ```
- **앱 번들 정보** (`Resources/Info.plist` 또는 `Package.swift`):
  - 앱 이름 (`.app` 파일명, 예: `PopPage.app`)
  - `CFBundleIdentifier` (예: `com.badugisoft.poppage`)
  - 최소 지원 macOS 버전 (`LSMinimumSystemVersion`, 예: `14.0` → `:sonoma`, `13.0` → `:ventura`)

---

## 2. `homebrew-tap`에 Cask 또는 Formula 추가

### A. Cask (macOS 앱)인 경우: `Casks/<name>.rb`

```ruby
cask "<name>" do
  version "<VERSION>" # v 접두사 제외 (예: "0.2.0")
  sha256 "<SHA256>"   # 릴리즈 .zip 에셋의 sha256

  url "https://github.com/badugisoft/<repo>/releases/download/v#{version}/<AssetName>-#{version}-macOS.zip"
  name "<Display Name>"
  desc "<한 줄 설명>"
  homepage "https://github.com/badugisoft/<repo>"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "<AppName>.app"

  zap trash: [
    "~/Library/Preferences/<CFBundleIdentifier>.plist",
    "~/Library/Application Support/<CFBundleIdentifier>",
  ]
end
```

> **주의**: `.github/workflows/update-tap.yml`은 `version "..."`과 `sha256 "..."` 줄을 정규식으로 치환하므로, 두 필드는 반드시 큰따옴표(`"..."`)로 작성합니다.

### B. Formula (CLI 도구)인 경우: `Formula/<name>.rb`

`Formula/<name>.rb`에 Homebrew Formula를 작성합니다. `update-tap.yml`이 `kind == "formula"`일 때 `Formula/<name>.rb`의 `version`과 `sha256`을 갱신합니다.

---

## 3. `homebrew-tap/README.md` 목록 추가

`README.md`의 `### Casks (macOS Apps)`(또는 Formula 섹션)에 설치 명령을 추가합니다.

```markdown
- **<Display Name>**: <한 줄 설명>
  ```bash
  brew install --cask <name>
  ```
```

---

## 4. 대상 프로젝트 릴리즈 워크플로우 연동

새 버전 릴리즈 시 `homebrew-tap`을 자동으로 업데이트하려면, 대상 프로젝트의 `.github/workflows/release.yml`에서 GitHub Release 생성 직후에 `repository_dispatch` 단계를 추가합니다.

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

### GitHub Secrets 설정
- 대상 프로젝트 저장소(`Settings → Secrets and variables → Actions`)에 `HOMEBREW_TAP_TOKEN` 시크릿을 등록해야 합니다.
- 해당 토큰에는 `badugisoft/homebrew-tap`에 `repository_dispatch`를 보낼 수 있는 권한(`contents: write` 또는 fine-grained PAT)이 필요합니다.

---

## 5. 대상 프로젝트 문서 업데이트 (선택)

대상 프로젝트의 `README.md` 및 `docs/README.*.md`에 Homebrew 설치 방법을 추가합니다.

```bash
brew tap badugisoft/tap
brew install --cask <name>
```

---

## 6. 커밋·푸시 및 설치 테스트

1. `homebrew-tap` 및 대상 프로젝트 변경 사항을 커밋·푸시합니다.
2. 로컬에서 설치가 정상 동작하는지 확인합니다:
   ```bash
   brew update
   brew info --cask badugisoft/tap/<name>
   ```
