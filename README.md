# iCloud Dotfiles Sync (yabai, skhd & opencode)

이 프로젝트는 macOS의 창 관리자인 `yabai`, 단축키 매니저인 `skhd`, 그리고 `opencode` 설정 파일들을 iCloud Drive를 통해 여러 Mac 기기 간에 자동으로 동기화하고 관리하기 위한 도구입니다.

## 🚀 프로젝트 개요

- **동기화 원본**: iCloud Drive (`~/Library/Mobile Documents/com~apple~CloudDocs/dotfiles/`)
- **관리 대상**:
  - `yabai`: `~/.config/yabai/yabairc`
  - `skhd`: `~/.config/skhd/skhdrc`
  - `opencode`: `~/.config/opencode/` 디렉토리 전체 (JSON 설정, 스크립트 등)
  - `WiFi Switcher`: WiFi 환경에 따라 `opencode` 설정을 자동 전환하는 `LaunchAgent` 및 스크립트

## 📦 설치 및 사용 방법

새로운 Mac 환경에서 설정을 적용하려면 아래 단계를 따르세요.

### 1. 저장소 클론
```bash
git clone https://github.com/korkt-kim/icloud-dotfiles.git ~/dev/icloud-dotfiles
cd ~/dev/icloud-dotfiles
```

### 2. 설치 스크립트 실행
스크립트는 iCloud 내의 설정 파일을 확인하고, 로컬 설정 경로(`~/.config`)에 심볼릭 링크를 생성합니다. 또한 WiFi 자동 전환을 위한 `LaunchAgent`를 등록합니다.

```bash
chmod +x install.sh
./install.sh
```

### 3. 서비스 재시작
설정이 반영되도록 서비스를 재시작합니다.
```bash
# yabai & skhd
yabai --restart-service
skhd --restart-service

# WiFi Switcher (설치 스크립트에서 자동 load 되지만 확인용)
launchctl list | grep opencode
```

## 🛠 주요 기능: WiFi Config Switcher

`~/.config/opencode/scripts/switch-opencode-config.sh` 스크립트가 10초마다 현재 연결된 WiFi SSID를 체크합니다.
- **Office WiFi (HK_office_i)**: `hyundai-*.json` 설정을 사용하도록 교체합니다.
- **Other WiFi**: `home-*.json` 설정을 사용하도록 교체합니다.

---
**주의**: 이 스크립트를 실행하기 전, iCloud Drive가 활성화되어 있고 `dotfiles` 디렉토리가 정상적으로 동기화되어 있는지 확인하세요.

## ❓ 트러블슈팅

- **심볼릭 링크 권한**: `install.sh` 실행 시 권한 오류가 발생하면 `sudo`가 필요할 수 있습니다.
- **iCloud 동기화**: `yabairc`나 `skhdrc`를 수정했는데 반영되지 않는다면, iCloud Drive 설정에서 해당 파일들이 동기화 대상으로 포함되어 있는지 확인하세요.
- **WiFi Switcher 로그**: `/tmp/opencode-wifi-switcher.log`를 통해 WiFi 감지 및 설정 전환 여부를 실시간으로 확인할 수 있습니다.
