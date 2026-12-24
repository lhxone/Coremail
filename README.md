# Coremail for macOS

[English](#english)

一款用 Swift 和 SwiftUI 开发的原生 Coremail 邮箱客户端，适用于 macOS 14 及以上版本。

- 收发和搜索邮件，使用富文本撰写邮件、添加附件和保存草稿。
- 查找联系人、浏览企业通讯录、查看日历。
- 使用 Touch ID 解锁应用，通过桌面小组件查看收件箱和自定义文件夹的未读总数。
- 手动收信、定时检查和推送刷新覆盖所有文件夹及子文件夹。草稿、已发送、已删除、垃圾和病毒邮件只更新各自的未读数，不计入总数或触发新邮件通知。

![Coremail 收件箱与 HTML 活动邀请函（虚构数据） / Inbox and HTML invitation with sample data](Artwork/Inbox.png)

## 快速开始

打开 Coremail，按提示填写服务器域名、邮箱地址和客户端专用密码。部分功能需要服务器支持。

## English

Coremail for macOS is a native email client built with Swift and SwiftUI for macOS 14 or later.

- Send and search email, compose rich-text messages, attach files, and save drafts.
- Find contacts, browse the company directory, and view your calendar.
- Unlock the app with Touch ID and check unread counts in the desktop widget.

To get started, open Coremail and enter your server domain, email address, and app-specific password. Some features require server support.

## 从源码构建与运行 / Build and run

在安装了 Xcode 的 Mac 上运行以下命令。
Run these commands on a Mac with Xcode installed.

```bash
Scripts/build-app.sh
open dist/Coremail.app
```
