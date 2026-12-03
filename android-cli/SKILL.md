---
name: android-cli
description: 通过 android CLI 创建、运行和检查 Android 项目，或管理指定的 SDK、模拟器与设备。
---

# Android CLI

用于明确通过 `android` CLI 创建、运行或检查 Android 项目、设备、SDK 和模拟器的任务。普通 Android 代码修改沿用项目现有流程。

## 环境与授权

先确认当前任务使用的机器和已有 `android` 可执行文件。CLI 不在路径时，先检查项目已有 Gradle/ADB/IDE 流程；只有完成当前任务确实需要 CLI 时才安排安装。安装、SDK 更新或移除不作为每次调用的前置步骤。

设备安装、采集、清数据及远程操作沿用项目已有授权边界；明确目标设备后执行已授权的动作。不要因列出可用命令就扩展操作范围。

## 选择任务

- 项目：`android create <template> --name=... --output=...`；在目标目录已有内容时先核对，避免覆盖。
- SDK：`android sdk list --all` 检查；按项目实际要求安装指定包，不默认升级全部 SDK。
- APK：`android run`；使用当前命令帮助确认 `--device`、`--apks` 和构建产物路径。
- 模拟器：`android emulator` 管理；不为排错默认删除已有 AVD。
- UI/设备交互：读 [设备交互](references/interact.md)，优先根据问题选择布局树或屏幕截图。
- Journey 测试：只在请求包含旅程验证或相关改动需要它时读 [Journey](references/journeys.md)。
- 新 API、迁移或参数不确定：用 `android docs search/fetch` 或 Android 官方文档核实；已有清晰任务不需要先搜索整套文档。
- 更多参数：按需查 `android help <command>`；离线说明见 [命令快照](references/cli-help.md)。

截图命令以当前帮助为准；随附快照提供的是 `android screen capture`，不要假设存在 `android screenshot`。

## 完成

交付用户要求的项目、APK、截图或诊断结论，并验证本次受影响流程。发现范围内失败继续修复并复验；环境或设备缺失时说明具体剩余项。CLI 自身更新仅在明确的维护任务中执行。
