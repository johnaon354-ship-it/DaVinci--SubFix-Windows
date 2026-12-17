# SubFix 3.5.0 Windows 版

适用于 64 位 Windows 10/11 和 DaVinci Resolve Studio。此包由 [HooperH/SubFix v3.5.0](https://github.com/HooperH/SubFix/tree/v3.5.0) 移植，复用了本机非官方 3.3.4 Windows 版的 Win32、进程、安装及 Qwen 适配代码。与上游 macOS 包分开维护。

## Windows 第 8 版修复

本地 Qwen 生成字幕时，如果某段有文字但时间戳为空或全为零，插件会保留文字，尝试结合相邻音频重新对齐。局部补识别失败时保留主结果。请复听长停顿、低音量和单字应答处。生成失败时诊断日志会记录子进程的错误信息。

## 安装与启动

1. 把 ZIP 完整解压到普通目录，保留 `.subfix_support` 文件夹。保存项目，关闭达芬奇。
2. 双击 `安装SubFix.cmd`。安装器会备份同名文件、复制脚本、配置环境。缺少 Python 或 FFmpeg 时会尝试通过 winget 联网安装。仅安装脚本可从解压目录运行 `powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\.subfix_support\install_windows.ps1`。
3. 启动达芬奇，打开「工作区 → 脚本 → SubFix → SubFix」。可以直接搜索字幕，或在「多时间线」勾选时间线并按回车搜索。双击匹配条目可跳转。
4. 启动后直接进入完整版「字幕工作台」。点击顶部「生成字幕」时会自动读取时间线上的 I/O 标记。在同一窗口选择音轨、长度和模型，核对识别范围和目标字幕轨再确认。
   - 有 I/O 标记时只识别选区，替换与范围相交的字幕，保留范围外的字幕。只有入点时识别到片尾，只有出点时从片头开始。
   - 没有 I/O 标记时识别全片，替换目标轨全部字幕。需要改范围时先返回字幕页，在达芬奇中设置或清除 I/O 后再点击「生成字幕」。
   - 点击「返回字幕」可取消。首次写回建议先复制时间线。旧版独立入口已合并，如菜单仍显示旧入口，保存项目并重启达芬奇。

## 本地千问与云端识别

- 本地生成字幕时，识别和对齐模型各按需加载一次，任务结束后释放显存。CUDA 会按启动时的可用显存选择每批 1 到 8 段音频。批量识别遇到显存不足会缩小批量重试。CPU 和需要逐段匹配长参考文稿的任务保留逐段识别，仍复用模型。两次独立生成之间不会常驻后台。
- 可在数据目录的 `last_generate_diagnostic.json` 中查看 `diagnostic.qwen_runtime`。其中 `loads` 是本次识别模型加载次数，`windows` 含补识别片段，`max_batch` 是成功处理的最大批量，`splits` 是因显存不足缩小批量的次数。
- 在完整版「模型中心」安装 Qwen3-ASR-0.6B 或 1.7B，再安装共享的 Qwen3-ForcedAligner-0.6B。识别和对齐权重合计约 3.7 GB 或 6.5 GB，Python 运行环境及 PyTorch 另需空间。安装包不含模型。首次准备依赖需要联网，按显卡环境选用 CUDA 或 CPU。
- 支持魔搭和 Hugging Face 下载。离线导入时，两类模型都选择包含配置、分词文件和 safetensors 权重的完整官方模型目录。Mac 的 GGUF 对齐文件不能直接导入。模型导入后如提示「准备运行环境」，请点击完成安装。
- 豆包使用云端时间戳，不需要本地千问。云端识别会向服务商发送音频，翻译和 AI 纠错会向配置的服务商发送文字。请自行配置相应 API Key。请勿分享安装后生成的凭据、缓存或项目记录。
- 在生成窗口选择音轨和识别方式。参考文稿支持 TXT、Markdown 和 DOCX，最多一万字。

## 路径与恢复

用户脚本目录为 `%APPDATA%\Blackmagic Design\DaVinci Resolve\Support\Fusion\Scripts\Utility`。默认数据目录为 `%LOCALAPPDATA%\SubFix`。旧脚本备份在 `%LOCALAPPDATA%\SubFix\backups`。安装失败时自动回滚复制的文件，依赖安装失败可单独重试。

建议使用常规 64 位 Python 3.12。未检测到 Python 或 FFmpeg 时，可在上述 Utility 目录运行「配置Windows环境.cmd」。指定自定义路径时，在 Utility 目录执行下列命令并按实际情况替换路径。

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\.subfix_support\configure_windows.ps1" -PythonPath "C:\Python312\python.exe" -FFmpegPath "D:\Tools\ffmpeg.exe" -DataRoot "D:\SubFixData"
```

升级使用对应的 Windows 安装包。插件不会安装 macOS 更新。还原旧版时请先退出达芬奇，将安装器输出的备份目录中的文件按原样复制回 Utility。卸载时只移除本包清单内的文件及生成的 windows-runtime.json，保留其他脚本和个人数据。
