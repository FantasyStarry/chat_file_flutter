# ChatFile - 聊天+文件互传+文件管理 App

一个基于Flutter的三端互通应用，包含聊天、文件互传和文件管理功能，采用简约时尚的黑白配色设计。

## 功能特性

1. **即时聊天** - 与联系人进行实时文字聊天
2. **文件传输** - 发送和接收各种类型的文件
3. **文件管理** - 浏览、管理和上传个人文件
4. **简约设计** - 黑白配色为主色调，简约时尚风格
5. **跨平台** - 支持Android、iOS和Web平台

## 屏幕截图

![聊天界面](screenshots/chat.png)
*聊天界面*

![文件管理](screenshots/files.png)
*文件管理界面*

## 技术栈

- Flutter SDK
- Dart语言
- file_picker - 文件选择
- permission_handler - 权限管理
- path_provider - 路径管理
- dio - 网络请求
- provider - 状态管理

## 项目结构

```
lib/
├── main.dart                 # 应用入口
├── models/                   # 数据模型
│   ├── message.dart          # 消息模型
│   └── contact.dart          # 联系人模型
├── screens/                  # 屏幕页面
│   ├── home_screen.dart      # 主屏幕
│   ├── chat_screen.dart      # 聊天屏幕
│   └── file_manager_screen.dart # 文件管理屏幕
├── widgets/                  # 自定义组件
│   ├── chat_bubble.dart      # 聊天气泡
│   ├── contact_list_item.dart # 联系人列表项
│   └── file_grid_item.dart   # 文件网格项
└── services/                 # 业务服务
    └── chat_service.dart     # 聊天服务
```

## 快速开始

1. 克隆项目
```bash
git clone <项目地址>
```

2. 安装依赖
```bash
flutter pub get
```

3. 运行应用
```bash
flutter run
```

## 设计理念

### 配色方案
- 主色调：黑色 (#000000)
- 辅助色：白色 (#FFFFFF)
- 强调色：深灰 (#2C2C2C)
- 背景色：浅灰 (#F5F5F5)

### UI风格
- 简约时尚设计
- 清晰的信息层级
- 直观的操作流程
- 响应式布局适配

## 核心功能说明

### 聊天功能
- 实时消息收发
- 消息气泡显示
- 文件消息特殊处理
- 在线状态显示

### 文件传输
- 支持多种文件格式
- 文件预览和下载
- 上传进度显示
- 文件分享功能

### 文件管理
- 文件分类浏览
- 文件上传功能
- 文件信息展示
- 文件操作菜单

## 未来扩展

1. 添加语音消息功能
2. 实现视频通话功能
3. 增加群聊支持
4. 添加文件搜索功能
5. 实现云同步功能

## 贡献

欢迎提交Issue和Pull Request来改进这个项目。

## 许可证

MIT License