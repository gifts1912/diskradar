# Disk Space Monitor · DiskRadar

Disk Space Monitor — Track free space and fast growth in selected folders. Estimate time remaining and identify growing files. Local processing on your computer.

[中文使用指南](packages/harness/README.zh.md) · [English guide](packages/harness/README.md) · [Zhiyuan Vision tools](https://www.zhiyuanv.com/software.html?lang=en)

## Try it in DeepSeek Harness

Start monitoring a folder in Harness. Wait for several intervals, review file growth and gaps, then stop monitoring.

[See the walkthrough](https://www.zhiyuanv.com/en/deepseek-harness-diskradar-plugin.html?utm_source=github_crosspromo&utm_medium=readme&utm_campaign=diskradar)

在 Harness 选择要监测的目录，开始采样。等待多个区间，查看增长文件和观测中断标志，排查结束后停止监测。

[操作教程](https://www.zhiyuanv.com/deepseek-harness-diskradar-plugin.html?utm_source=github_crosspromo&utm_medium=readme&utm_campaign=diskradar)

## Install

```bash
dsh plugin --profile web add dsh-diskradar
```

Use DeepSeek Harness 0.4.0-rc.1. Choose the profile you run, close it before installation, then restart it. Each profile has its own plugin list.

```bash
dsh plugin --profile web add dsh-diskradar@0.1.2
```

For Desktop, start it once, quit it fully, then install into its desktop profile.

```bash
dsh plugin --profile desktop add dsh-diskradar@0.1.2
```

If your registry has not picked up the release or your package manager delays new versions, download the [release archive](https://github.com/gifts1912/diskradar/releases/download/v0.1.2/dsh-diskradar-0.1.2.tgz). From the folder containing that file, run the following command for the web profile. Replace web with desktop for the desktop application.

```bash
dsh plugin --profile web add ./dsh-diskradar-0.1.2.tgz
```

![DiskRadar demo](assets/demo-diskradar-en.gif)

## Features

- Track free space and fast growth in selected folders
- Estimate time remaining and identify growing files
- Process files locally without uploading source data

## Example

Open a local workspace in Harness. Click Try Demo in the welcome area to explore the sample in the right panel. For your own work, open the plugin from the document preview toolbar. Use paths relative to the open workspace and review any confirmation in the panel before allowing a write.

Opening More tools requests and caches a list from ZhiyuanV as needed. It sends the plugin name, version, language, host, OS and display settings. Workspace paths, files and conversations stay out of this request.

## Uninstall

Close the running profile before removing the package. Use the same profile you chose when installing.

```bash
dsh plugin --profile web remove dsh-diskradar
```

## 中文安装

磁盘空间监控 · DiskRadar 适用于 DeepSeek Harness 0.4.0-rc.1。网页端和桌面端的插件分别安装。请先关闭对应的应用，按上方步骤安装，重启后点击「体验示例」。可在工作台右上角打开「更多工具」查看产品目录。

## DiskRadar · 磁盘空间监控

磁盘空间监控：监测所选目录的增长和卷余量，估算剩余时间并定位快速增长文件。仅读元数据，不删除文件，本机处理。

打开「更多工具」时，插件会按需向智元视界请求并缓存工具清单。请求包含插件名、版本、语言、宿主、系统和展示配置，不含工作区路径、文件或对话内容。

从 Harness 本机工作区的文档预览工具栏进入，右下角可体验内置示例。文件路径相对当前工作区，输出目录需已存在。确认操作请在本机页面执行。

操作顺序　status → growth → explain

### 观察窗口

在本机 Harness 工作区中授权一个目录（`.` 表示当前工作区）。默认每 5 秒采集一次账户可用空间，保留最近 13 个端点。连续三个下降区间且预计剩余时间少于 15 分钟时显示快速下降。可设置紧急底线，紧急事件不受静默影响。

配额为目录逻辑长度，设置 0 关闭。两次完整盘点连续超额才显示。单轮最多 10,000 项，忽略隐藏目录、符号链接和跨卷目录。增长热点只作关联证据。独立 CLI 提供回放和离线状态，不自行发起扫描。

## Distribution

The prebuilt Harness plugin is in [packages/harness](packages/harness). See [license terms](packages/harness/LICENSE.md). This independent plugin is published by Zhiyuan Vision.

## Local MCP and CLI

Node.js 24 or newer is required. Inspect the command list before using real files. Run this in a directory you control.

```bash
npx -y diskradar-mcp@0.1.2 describe
npx -y diskradar-mcp@0.1.2 serve --open
```

Use `npx -y diskradar-mcp@0.1.2 mcp` for stdio. To register with one of Cursor, Claude Code or Codex, use `npx -y diskradar-mcp@0.1.2 install --hosts cursor`, substituting `claude-code` or `codex` as needed. Use `uninstall` with the same host to remove registration. The local panel uses paths relative to the current workspace. Confirm any writes in the panel. The standalone CLI cannot observe live Harness sessions. Skill-only installations have no direct access to your computer.

## 本机使用

在自己的测试工作区中运行，先试用内置示例。需要实时会话的功能只能在支持的 Harness 宿主内使用，独立模式仅处理已提供的本地资料或离线记录。确认写入前请核对范围和目标目录。不要将凭据、私人会话或原始名单粘贴到外部服务。遇到问题时请在 [Issues](https://github.com/gifts1912/diskradar/issues) 提供版本、复现步骤与脱敏示例。

![DiskRadar 中文示例](assets/demo-diskradar-zh.gif)

## DeepSeek Harness

[磁盘空间快用完了，哪个文件在变大？](https://www.zhiyuanv.com/deepseek-harness-diskradar-plugin.html?utm_source=github_crosspromo&utm_medium=readme&utm_campaign=diskradar) · [智能体运维](https://www.zhiyuanv.com/deepseek-harness-agents-workflows.html?utm_source=github_crosspromo&utm_medium=readme&utm_campaign=diskradar)

点击「体验示例」观察三个采样区间。示例为模拟下降曲线，不会真的写满硬盘。 示例剩余 10 GiB，每 5 秒减少 500 MiB，按当前速度估算约 102.4 秒。

[Which file is growing as free disk space falls?](https://www.zhiyuanv.com/en/deepseek-harness-diskradar-plugin.html?utm_source=github_crosspromo&utm_medium=readme&utm_campaign=diskradar) · [Agent operations](https://www.zhiyuanv.com/en/deepseek-harness-agents-workflows.html?utm_source=github_crosspromo&utm_medium=readme&utm_campaign=diskradar)

Run the example and inspect three intervals. This uses simulated consumption and does not fill your drive. With 10 GiB free and 500 MiB lost every five seconds, the estimate is 102.4 seconds.

[More local tools by Zhiyuan Vision](https://www.zhiyuanv.com/software.html?utm_source=github_crosspromo)
