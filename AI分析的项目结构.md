# Spin Hero 项目结构说明

## 项目概述

Spin Hero 是一个基于 Godot 引擎开发的游戏项目。从现有文件结构可以看出，该项目采用了模块化的设计方式，通过插件来扩展功能。

## 项目目录结构

Spin Hero/
├── addons/
│ └── label_font_auto_sizer/
│ ├── plugin.cfg
│ └── plugin.gd


## 文件及目录详细说明

### 根目录

项目根目录包含整个游戏项目的所有资源和配置文件。

### addons 目录

存放项目使用的插件目录。

#### label_font_auto_sizer 插件

这是一个标签字体自动调整大小的插件，用于动态调整Label节点的字体大小。

- [plugin.cfg](file://e:\game\Spin%20Hero源码\addons\label_font_auto_sizer\plugin.cfg): 插件配置文件
  - 定义了插件的基本信息：
    - 名称: label font auto sizer
    - 描述: label font auto sizer plugin
    - 作者: Unknown
    - 版本: 1.0
    - 入口脚本: plugin.gd

- [plugin.gd](file://e:\game\Spin%20Hero源码\addons\label_font_auto_sizer\plugin.gd): 插件的主脚本文件（尚未在上下文中显示具体内容）
  - 实现插件的核心功能逻辑
  - 处理Label节点字体大小的自动调整

## 总结

当前项目结构相对简单，主要包含一个用于自动调整Label字体大小的插件。这表明项目可能还在开发初期阶段，或者是一个专注于特定功能的小型游戏项目。完整的项目结构应该还包括场景文件、脚本文件、资源文件等目录，但在当前提供的上下文中未显示这些内容。