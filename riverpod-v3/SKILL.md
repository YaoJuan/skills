---
name: riverpod-v3
description: 实现、排查或明确迁移 Riverpod 3 状态管理；按项目实际版本和问题主题读取参考资料。
metadata:
  reference_scope: Riverpod 3主题索引；包版本以项目锁文件为准
  version: 3.1.0
  keywords: flutter, dart, state management, riverpod, provider, reactive, notifier
---

# Riverpod 3

用于 Riverpod 3 的状态管理实现、排错和明确迁移任务。先读当前项目的 `pubspec.yaml` 与锁文件，沿用其依赖和项目约束。项目仍用 Riverpod 2 时按对应版本处理；普通修复不会因本技能而自动升级、重新生成全项目代码或迁移架构。

## 按问题读取

| 任务 | 参考 |
|---|---|
| 已授权的新项目接入或安装 | [入门](references/getting_started.md) |
| Provider、Consumer、Ref、Family、生命周期 | [概念](references/concepts.md)，只读相关主题 |
| 生成注解与 build_runner | [代码生成](references/codegen.md) |
| Mutations、持久化、重试 | [高级特性](references/advanced.md)，先核对实验性和项目版本 |
| Provider/Widget 使用边界 | [最佳实践](references/best_practices.md) |
| 已明确要求的版本迁移 | [迁移](references/migration.md)，只读实际起止版本 |
| Hooks | [Hooks](references/hooks.md) |
| 防抖、取消网络请求等 | [其他主题](references/other.md) |
| 入门教学示例 | [指南](references/guides.md) |

## Ref 与初始化边界

- 响应式 UI 在构建中用 `watch`；事件的一次性读取用 `read`，不以 `read` 替代需要响应更新的订阅。
- 不把“initState 不能使用任何 ref”当作通用规则。`ConsumerState` 提供 `ref`；构建外的订阅使用版本支持的 `listenManual`，不要把普通 `listen/watch` 直接搬进生命周期。
- “可以访问 ref”不等于“应在 Widget 中外部初始化共享 Provider”。Provider 的自身初始化、页面作用域和副作用触发应分别设计，避免竞态和返回页面时覆盖共享状态。
- 调用签名、导入位置和默认销毁行为按锁定版本及上游文档核对；本地摘录不是当前 API 的完整认证，不把包版本示例当作默认升级目标。

以上边界于 2026-11-11 对照 [Refs](https://riverpod.dev/docs/concepts2/refs)、[DO/DON'T](https://riverpod.dev/docs/root/do_dont) 和 [ConsumerState API](https://pub.dev/documentation/flutter_riverpod/latest/flutter_riverpod/ConsumerState-class.html) 核验。历史参考按任务选读，需要具体 API 时继续核实对应版本。

## 完成

完成请求涉及的状态流修改与受影响测试；不把无关的全项目迁移或重复生成当作完成条件。构建与设备验证使用项目指定主机，缺设备或环境时明确剩余验证项。
