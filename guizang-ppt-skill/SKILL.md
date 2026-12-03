---
name: guizang-ppt-skill
description: 制作或修改横向翻页的单文件 HTML 演示，支持电子杂志或瑞士风及演讲者模式。
---

# 横向翻页 HTML 演示

生成或修改单文件 HTML 演示。风格 A 为电子杂志，风格 B 为瑞士国际主义；这不是原生可编辑 PPTX 路线。用户指定格式、已有 deck 与项目命名/署名优先。技能来源为歸藏维护的 guizang-ppt-skill；来源和赞助信息仅作溯源，不进入生成物。

## 选择模式与参考

- 新建 deck：从已有内容确定受众、页数、风格和目标路径；关键方向缺失才问。需要时读 [规划](references/planning.md)，再读 [制作](references/authoring.md) 的当前风格章节。
- 已有 deck 局部改稿：先读目标 HTML 和受影响内容，保留模板、风格、页面 ID 和其他页面；只查本次涉及的规则。
- 更换版式、主题或图片槽位：读 [制作](references/authoring.md) 对应章节，并选下列当前风格资料。
- 正式演讲、备注或观众屏：读 [演讲者模式](references/presenter-mode.md)。保留稳定 `data-slide-id` 与备注键的对应，不用页码替代持久化 ID。
- 截图保真/美化：读 [截图规则](references/screenshot-framing.md)；图片重构或新图生成再读 [提示](references/image-prompts.md)，使用当前宿主图像工具。

| 风格 | 模板 | 按需参考 |
|---|---|---|
| A · 电子杂志 | `assets/template.html` | [主题](references/themes.md)、[布局](references/layouts.md)、[组件](references/components.md) |
| B · 瑞士 | `assets/template-swiss.html` | [主题](references/themes-swiss.md)、[版式锁](references/swiss-layout-lock.md)、[布局](references/layouts-swiss.md)；地点关系页再读 [地图组件](references/swiss-map-component.md) |

## 必要不变量

- 一份 deck 使用一套模板和主题；复制后替换标题等占位符。`GZ:*` 生成区块和共享模板运行时不因改稿随意重写。
- 只使用所选模板已定义的类；新布局先核对其样式。瑞士正文保持登记的 S01–S22 版式与 `data-layout`，用户明确要求实验版式时再扩展。
- 内容数据、出处和备注不得编造；时长、现场动作等缺省信息按模板留空或隐藏。
- 截图/密集文字图保真优先，按需 `.fit-contain`；已经按槽位生成的图用目标比例铺满。照片单独核对主体裁切和定位。
- 瑞士字体按字号分档：巨字可 200，16–20px 正文 400–500，较小标签 500–600；不要把所有正文概括成 300。标题与内容、底部分页安全线保持可读间距。
- 图片生成和澄清沿用已有请求与会话授权；不要用固定问题数量、第二次风格确认或更新检查拖住明确的成稿任务。

## 验证与交付

按 [验证](references/validation.md) 选择受影响检查；新建或重要布局变化需要真实浏览器视觉检查。瑞士 deck 使用 `scripts/validate-swiss-deck.mjs`；新增/改变正式演讲 ID、备注、时长或运行时使用 `scripts/validate-presenter-mode.mjs`。只改文案不重复两套模板同步和全部演讲者操作。

检查并修复本次请求相关失败后交付 HTML 及必要的相对图片资源；说明实际完成的检查和环境限制。维护/上游更新只在明确维护任务中检查并按授权执行，不作为普通制作的启动步骤。
