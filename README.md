# muyu-widget

最小验证：在 GitHub Actions 云端 Mac 上用 swiftc 命令行编出含 WidgetKit 挂件扩展的 iOS IPA。

- `app/`：空 SwiftUI 主 App
- `widget/`：静态功德挂件（Widget Extension）
- `scripts/build.sh`：云端 Mac 编译打包脚本
- `.github/workflows/build.yml`：手动触发的 macOS runner 流水线

> 说明：挂件为静态展示，不能在桌面/锁屏内发声、震动或持续动画；点按挂件最多打开主 App。
