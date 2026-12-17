# SubFix for Windows V1.0

适用于 DaVinci Resolve Studio 的字幕工作台。感谢原作者 [HooperH](https://github.com/HooperH) 开发 SubFix。本 Windows 定制版基于 [SubFix v3.5.0](https://github.com/HooperH/SubFix/tree/v3.5.0) 移植，安装器内部版本为 3.5.0-windows.8。原项目及第三方组件的权利归各自作者所有。

## 安装

1. 使用 Windows 10/11 x64。下载 ZIP，完整解压，保留 `.subfix_support` 文件夹。
2. 保存项目，退出达芬奇。双击 `安装SubFix.cmd`。若缺少 Python 或 FFmpeg，安装器会尝试联网补齐依赖。
3. 启动达芬奇，选择 **工作区 → 脚本 → SubFix → SubFix**。
4. 首次使用本地识别，请在 **模型中心** 下载或导入 Qwen3-ASR-0.6B 或 1.7B，再添加共用的 Qwen3-ForcedAligner-0.6B。按提示准备运行环境。仓库没有模型权重或预装运行环境。

## 生成字幕

先复制时间线做测试。点击 **生成字幕**，选择人声音轨、识别方式和目标字幕轨，核对范围再确认。已设置入点和出点时，只处理所选区域。未设置时处理全片。只设一个标记时，另一端延伸至片头或片尾。

使用本地 Qwen 时，识别模型在同一任务中复用。另选云服务时，请先确认素材可以发送至对应服务商。更多步骤见 [Windows 使用说明](Windows使用说明.md)，或下载后用浏览器打开 [使用教程](使用教程.html)。

点击工作台右下角的 **JHao · V1.0**，即可在默认浏览器中打开 [GitHub 仓库](https://github.com/johnaon354-ship-it/--SubFix-Windows)。

## 仓库结构

- `SubFix/SubFix.lua` 包含工作台界面和 Windows 加载代码。
- `.subfix_support/` 包含字幕生成、模型管理、分段配置和安装脚本。
- `subfix-update-manifest.json` 用于校验安装文件。修改清单中的文件时，需同步更新对应的 SHA-256。
- 提交时请保留 `.subfix_support`、`.gitattributes` 和 `.gitignore`。不要提交个人密钥、模型、日志、音频或项目数据。
