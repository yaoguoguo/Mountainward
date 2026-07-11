# Mountainward UIKit App Implementation Plan

> **For Claude:** REQUIRED SUB-SKILL: Use superpowers:executing-plans to implement this plan task-by-task.

**Goal:** Build a compile-ready native UIKit iOS 17 project skeleton for Mountainward with Core Data, CloudKit preparation, HealthKit, notifications, MVP screens, and README documentation.

**Architecture:** Generate `Mountainward.xcodeproj` plus a Swift/UIKit source tree. Use `NSPersistentCloudKitContainer` as the persistence boundary, small UIKit view helpers for cards/forms, and view models for screen data where useful. Keep integrations native and avoid Pod dependencies for the MVP.

**Tech Stack:** Swift, UIKit, Core Data, CloudKit, HealthKit, UserNotifications, XCTest, Xcode 26.

---

### Task 1: Project And Resource Skeleton

**Files:**
- Create: `Mountainward.xcodeproj/project.pbxproj`
- Create: `Mountainward/Resources/Info.plist`
- Create: `Mountainward/Resources/Mountainward.entitlements`
- Create: `Mountainward/Resources/LaunchScreen.storyboard`
- Create: `Mountainward/Resources/Assets.xcassets/Contents.json`
- Create: `Mountainward/Resources/Assets.xcassets/AppIcon.appiconset/Contents.json`

**Steps:**
1. Generate an iOS app target and unit test target.
2. Configure iOS 17 deployment, UIKit lifecycle, Swift 5, bundle id placeholder, Info.plist, entitlements, and resource compilation.
3. Run `xcodebuild -list -project Mountainward.xcodeproj`.

### Task 2: Core App Bootstrap

**Files:**
- Create: `Mountainward/App/AppDelegate.swift`
- Create: `Mountainward/App/SceneDelegate.swift`
- Create: `Mountainward/Screens/MainTabBarController.swift`

**Steps:**
1. Implement UIKit app lifecycle.
2. Wire the tab bar to Home, Logs, Projects, Trips, Gear, and More.
3. Verify the app target compiles far enough to resolve entry points.

### Task 3: Core Data Model And Persistence

**Files:**
- Create: `Mountainward/Resources/Mountainward.xcdatamodeld/Mountainward.xcdatamodel/contents`
- Create: `Mountainward/Core/Persistence/PersistenceController.swift`
- Create: `Mountainward/Core/Persistence/CoreDataStack.swift`
- Create: `Mountainward/Core/Persistence/CoreDataEntityFactory.swift`
- Create: `MountainwardTests/PersistenceControllerTests.swift`

**Steps:**
1. Define the requested entities, fields, and relationships in the Core Data model.
2. Implement `NSPersistentCloudKitContainer` with CloudKit private database preparation, in-memory mode, merge policy, and remote change merging.
3. Add helper methods to create OutdoorSession, ClimbProject, TripPlan, PackingItem, and GearItem.
4. Add unit tests for in-memory persistence and entity creation.

### Task 4: Design Tokens, Utilities, And Models

**Files:**
- Create files under `Mountainward/Core/Design/`, `Mountainward/Core/Utilities/`, and `Mountainward/Models/`
- Create: `MountainwardTests/UtilityTests.swift`

**Steps:**
1. Add colors, typography, spacing, date formatter factory, result helpers, and app enums.
2. Add tests for deterministic date formatter and notification type copy.

### Task 5: Native Integration Managers

**Files:**
- Create: `Mountainward/Core/Cloud/CloudSyncStatus.swift`
- Create: `Mountainward/Core/Health/HealthKitManager.swift`
- Create: `Mountainward/Core/Health/HealthMetric.swift`
- Create: `Mountainward/Core/Notifications/NotificationManager.swift`
- Create: `Mountainward/Core/Notifications/NotificationType.swift`

**Steps:**
1. Implement HealthKit availability, authorization, step count, distance, workouts, and latest heart-rate reads.
2. Implement local notification authorization, scheduling, cancellation, and status reads.
3. Keep permission requests behind Settings screens only.

### Task 6: UIKit Shared Components

**Files:**
- Create: `Mountainward/Screens/Shared/BaseListViewController.swift`
- Create: `Mountainward/Screens/Shared/FormViewController.swift`
- Create: `Mountainward/Screens/Shared/InfoCardView.swift`
- Create: `Mountainward/Screens/Home/HomeHeaderView.swift`
- Create: `Mountainward/Screens/Home/DashboardCardView.swift`

**Steps:**
1. Add reusable table/list empty state and card views.
2. Use Auto Layout and no SwiftUI imports.

### Task 7: MVP Screens

**Files:**
- Create view controllers and view models under `Mountainward/Screens/Home/`, `Log/`, `Projects/`, `Beta/`, `Trips/`, `Gear/`, `Growth/`, and `Settings/`

**Steps:**
1. Implement Home cards from Core Data.
2. Implement lists, detail pages, and new-item forms for logs, projects, trips, packing items, and gear.
3. Implement Beta and Growth placeholders with useful MVP UI.
4. Implement Settings with CloudKit status, HealthKit, and notifications entry points.

### Task 8: Documentation And Final Verification

**Files:**
- Modify: `README.md`

**Steps:**
1. Document project purpose, opening instructions, Xcode version, manual capabilities, CloudKit, HealthKit, notifications, MVP status, and next steps.
2. Run `rg "SwiftUI|import SwiftUI" Mountainward MountainwardTests` and confirm there are no SwiftUI usages.
3. Run `xcodebuild -project Mountainward.xcodeproj -scheme Mountainward -destination 'platform=iOS Simulator,name=iPhone 17' build`.
4. Run unit tests if a matching simulator is available.

