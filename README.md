# iCloud Dotfiles Sync (yabai & skhd)

이 프로젝트는 macOS의 창 관리자인 `yabai`와 단축키 매니저인 `skhd` 설정 파일을 iCloud Drive를 통해 여러 Mac 기기 간에 자동으로 동기화하고 관리하기 위한 도구입니다.

## 🚀 프로젝트 개요

- **동기화 원본**: iCloud Drive (`~/Library/Mobile Documents/com~apple~CloudDocs/dotfiles/`)
- **관리 대상**:
  - `~/.config/yabai/yabairc`
  - `~/.config/skhd/skhdrc`
  - `~/.config/skhd/yabai_skhd_shortcuts.md` (선택 사항)
- **작동 방식**: iCloud Drive에 원본 파일을 두고, 로컬의 `~/.config` 경로에 심볼릭 링크를 생성하여 실시간 동기화를 유지합니다.

## 📦 설치 및 사용 방법

새로운 Mac 환경에서 설정을 적용하려면 아래 단계를 따르세요.

### 1. 저장소 클론
```bash
git clone https://github.com/korkt-kim/icloud-dotfiles.git ~/dev/icloud-dotfiles
cd ~/dev/icloud-dotfiles
```

### 2. 설치 스크립트 실행
스크립트는 iCloud 내의 설정 파일을 확인하고, 로컬 설정 경로에 심볼릭 링크를 생성합니다. (기존 파일이 있다면 `.backup`으로 백업됩니다.)

```bash
chmod +x install.sh
./install.sh
```

### 3. 서비스 재시작
설정이 반영되도록 서비스를 재시작합니다.
```bash
yabai --restart-service
skhd --restart-service
```

## 🛠 구조 설명

- `install.sh`: iCloud의 `dotfiles` 디렉토리와 로컬의 `~/.config`를 연결하는 핵심 스크립트입니다.
- `iCloud/dotfiles/`: 모든 설정 파일의 실제 데이터가 저장되는 위치입니다. 한 기기에서 수정하면 iCloud를 통해 모든 기기에 즉시 반영됩니다.

---
**주의**: 이 스크립트를 실행하기 전, iCloud Drive가 활성화되어 있고 `dotfiles` 디렉토리가 정상적으로 동기화되어 있는지 확인하세요.
