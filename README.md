# Thunderbird 162 简体中文补充包

适用于已使用简体中文界面的 Thunderbird 162.x。如果“设置”里还有 `Notifications`、`Display language` 或 `Server settings` 这样的英文，可以用这个非官方语言包补齐译文。

**[下载安装包（XPI）](https://github.com/rabbitq-0082/thunderbird-zh-cn-plus/releases/latest/download/Thunderbird-162-zhCN.xpi)** · [版本与校验值](https://github.com/rabbitq-0082/thunderbird-zh-cn-plus/releases/latest) · [查看翻译源码](src/localization/zh-CN/)

| 原界面 | 启用后 |
| --- | --- |
| Accounts | 账户 |
| Notifications | 通知 |
| Display language | 显示语言 |
| Network and storage | 网络与存储 |
| Server settings | 服务器设置 |
| Security and sign-in | 安全与登录 |
| Copies and folders | 副本与文件夹 |

## 安装

1. 在“帮助 → 关于 Thunderbird”确认版本为 **162.x**，显示语言为**简体中文**。
2. 下载上面的 `.xpi` 文件，保留原扩展名，无需解压。
3. 在 Thunderbird 中打开“☰ → 附加组件和主题”（部分菜单显示“扩展和主题”）。在齿轮菜单里选择“从文件安装附加组件…”，选中下载的 XPI。
4. 保存正在撰写的邮件，完整退出并重新打开 Thunderbird。进入“设置”，检查是否显示“通知”和“显示语言”。

若提示版本不兼容，请核对版本。此包只适配 162 系列，不建议修改版本限制或降低安全设置。

**卸载**时，在附加组件管理器的“语言”页找到“简体中文补充包（Thunderbird 162）”，选择移除，重新启动即可使用原版翻译。

## 覆盖范围

保留 Windows 版 Thunderbird 162.0 内置的 10,381 条简体中文资源，另补入 510 条，分布在 51 个 Fluent 文件中。资源条目包括标签、提示、快捷键和格式模板，数量不等于菜单项数。

| 模块 | 补入条目 |
| --- | ---: |
| 邮件与设置 | 466 |
| 日历 | 12 |
| 聊天 | 2 |
| 开发者工具 | 20 |
| 通用界面 | 10 |

安装包仅包含 `manifest.json` 和 284 个 `.ftl` 语言文件，无可执行脚本，不申请邮箱访问权限。此包不会翻译邮件正文、服务器文件夹名称或第三方扩展。品牌名称和部分开发工具命令仍可能显示英文。

## 验证与构建

在 Windows 64 位 Thunderbird 162.0 的独立配置上测试了安装、重启、移除和再次启动。语言引擎读取了 510 条补充资源。抽查的 20 个菜单和设置条目在启用后显示中文，移除后恢复原文。未逐屏验证全部界面的排版。

仓库保存了可编辑的最终译文。使用 Python 3.9 或更高版本在仓库根目录运行以下命令，无需安装第三方依赖。

```shell
python build.py
```

输出文件为 `dist/Thunderbird-162-zhCN.xpi`。构建脚本会检查清单、文件类型和包内内容。首版在 Windows、Python 3.13、zlib 1.3.1 下复现了相同的 SHA-256。其他压缩库版本可能产生不同的压缩字节。

在 PowerShell 中可以校验下载文件，再与对应 Release 中的 `SHA256SUMS.txt` 对照。

```powershell
Get-FileHash -Algorithm SHA256 -LiteralPath ".\Thunderbird-162-zhCN.xpi"
```

## 来源和许可

基于 Thunderbird 162.0 官方简体中文资源，参考同版本繁体中文译文，转为简体后按内地用语校对。详见[来源说明](NOTICE.md)和 [MPL 2.0 许可证](LICENSE)。

本项目由社区独立维护，未经 Mozilla 或 Thunderbird 官方发布或认可。
