# 向山 / Mountainward

记录每一次向山而行。

Mountainward 是一个面向攀岩、野攀、徒步、登山的个人成长记录 App。第一版聚焦个人记录和成长档案：活动记录、攀岩 Project、Beta 笔记、野攀/徒步/登山路书、装备清单、装备库，并为 iCloud 同步、HealthKit 和本地通知预留能力。

## 技术栈

- Xcode 原生 iOS 项目
- Swift
- UIKit
- Core Data
- `NSPersistentCloudKitContainer`
- CloudKit private database 准备
- HealthKit 预留
- UserNotifications 本地通知
- iOS 17+
- 无第三方依赖

## 如何打开项目

1. 使用 Xcode 26 或更新版本打开 `Mountainward.xcodeproj`。
2. 选择 `Mountainward` scheme。
3. 选择 iOS 17+ 模拟器或真机。
4. 点击 Run。

命令行验证：

```bash
xcodebuild -project Mountainward.xcodeproj -scheme Mountainward -destination 'platform=iOS Simulator,name=iPhone 17' build
```

如果本机没有 `iPhone 17` 模拟器，请用 `xcrun simctl list devices available` 查看可用设备并替换 destination。

## 需要手动开启的 Capabilities

Xcode 工程已经包含 entitlements 文件占位，但 CloudKit 和 HealthKit 真机能力仍需要在 Apple Developer/Xcode 中确认配置：

- iCloud
- CloudKit
- iCloud Container，例如 `iCloud.com.example.mountainward`，上线前请替换为团队真实 container
- HealthKit
- Notifications
- Push Notifications 或 Background Modes：仅未来做远程推送/后台同步时需要

## iCloud / CloudKit 配置说明

`PersistenceController` 使用 `NSPersistentCloudKitContainer(name: "Mountainward")`，并设置：

- 自动合并远程变化
- `NSMergeByPropertyObjectTrumpMergePolicy`
- persistent history tracking
- remote change notification
- CloudKit private database container options
- in-memory store，用于测试

CloudKit 真机测试需要：

- Apple Developer 账号
- 真机登录 iCloud
- 正确的 Bundle ID、iCloud container 和 entitlements
- 在 Xcode Signing & Capabilities 中开启 iCloud + CloudKit

## HealthKit 真机测试说明

`HealthKitManager` 提供：

- `isHealthDataAvailable()`
- `requestAuthorization(completion:)`
- `fetchTodayStepCount(completion:)`
- `fetchTodayWalkingRunningDistance(completion:)`
- `fetchRecentWorkouts(completion:)`
- `fetchLatestHeartRate(completion:)`

App 不会在启动时请求 HealthKit 权限。请进入 `成长 -> 设置 -> HealthKit 授权` 手动触发授权。

第一版只读取健康数据，不写入 HealthKit。`NSHealthShareUsageDescription` 和 `NSHealthUpdateUsageDescription` 已写入 `Info.plist`。

## 通知测试说明

`NotificationManager` 支持：

- 请求通知权限
- 活动后复盘提醒
- 出发前装备检查提醒
- Project 再尝试提醒
- 周总结提醒
- 取消全部通知
- 查询授权状态

App 不会在启动时强制请求通知权限。请进入 `成长 -> 设置 -> 通知权限` 手动触发授权和示例提醒。

## 当前 MVP 功能

- UIKit Tab Bar：首页、记录、Project、路书、装备、成长
- 首页展示下一次行动、最近记录、当前 Project、待准备路书、本周概览
- 创建 OutdoorSession 并保存到 Core Data
- 创建 ClimbProject 并保存到 Core Data
- 创建 TripPlan 并保存到 Core Data
- Trip 装备清单：添加 PackingItem、勾选 packed 状态、显示完成度
- 创建 GearItem 并保存到 Core Data
- Beta 模块占位和详情结构
- Growth 简单统计页面
- Settings 中包含 iCloud 状态、HealthKit 授权入口、通知入口

## 下一步开发计划

- 为活动类型、装备分类、Project 状态增加 UIKit 选择器
- 增加 RouteAttempt 创建流程，并关联 OutdoorSession/ClimbProject
- 增加 BetaNote 创建、图片/视频 identifier 绑定和标注编辑器
- 增加 Trip 路书模板和装备清单模板
- 增加 Core Data 迁移策略和 CloudKit 冲突可视化
- 接入 HealthKit 趋势摘要到 Growth 页面
- 增加 UI tests 覆盖创建记录、Project、Trip、PackingItem、GearItem 的关键路径
