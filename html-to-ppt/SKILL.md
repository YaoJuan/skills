---
name: html-to-ppt
description: 使用 Marp 将 Markdown 演示内容导出为 PowerPoint、PDF 或 HTML；用于明确的 Marp 转换任务。
license: MIT
metadata:
  integration_note: 历史模型和office-mcp字段仅作来源元数据；执行以当前宿主和Marp可用能力为准。
  version: '1.0'
  author: claude-office-skills
  category: conversion
  tags: '["html","pptx","conversion","slides"]'
  department: All
  models: '{"recommended":["claude-sonnet-4","claude-opus-4"],"compatible":["claude-3-5-sonnet","gpt-4","gpt-4o"]}'
  mcp: '{"server":"office-mcp","tools":["pptx_to_html"]}'
  capabilities: '["html_conversion","slide_generation"]'
  languages: '["en","zh"]'
---

# Marp 内容转换

将 Markdown 演示内容导出为 PowerPoint、PDF 或 HTML。已有任意网页 HTML 应先提取结构为 Marp Markdown；不承诺逐像素还原网页。用户要求原生对象逐项可编辑的 PPTX 时，选择支持该交付的主作者工具，不把默认图像型导出描述为完全可编辑。

## 转换

1. 读取输入、页序、用户选定的主题和输出格式；保留已有内容与品牌规则。信息充分就执行，不另设大纲确认门。
2. 使用项目已有 Marp CLI。先查 `marp --help` 核对参数与本机浏览器依赖；缺件时先说明具体缺件，再按已授权范围补齐，不默认安装或升级全局包。
3. 将内容保存为 Markdown，并用当前 CLI 导出到用户给定路径。常用调用为 `marp input.md --pptx -o output.pptx`，PDF/HTML 按帮助选择。
4. 打开导出文件或渲染检查受影响页面，核对页数、顺序、文字和布局；修复范围内错误后交付文件。

复杂主题、布局语法或示例按需读 [Marp 指南](references/marp-guide.md)。不需要先读取全部基础 Markdown 教程。

## 限制与来源

默认 PPTX 输出的可编辑性取决于 Marp 的导出模式，不假设支持所有 PowerPoint 动画、媒体或对象编辑。只交付实际生成并检查过的格式。需要不确定的参数或导出行为时查 [Marp CLI](https://github.com/marp-team/marp-cli) 与 [Marp](https://marp.app/)。
