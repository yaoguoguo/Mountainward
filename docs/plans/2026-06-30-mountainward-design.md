# Mountainward UIKit App Design

## Goal

Create a native iOS 17 app skeleton for Mountainward, a personal outdoor growth journal for climbing, hiking, and mountaineering.

## Product Shape

Mountainward focuses on private records, reflection, route/project notes, trip planning, packing checks, gear tracking, and future health-informed growth summaries. The first version does not include login, community, navigation, or a public route database.

## Architecture

The app uses Swift and UIKit with an AppDelegate/SceneDelegate lifecycle. A `UITabBarController` hosts the primary areas: Home, Logs, Projects, Trips, Gear, and More. Growth and Settings live under More so the tab bar stays usable while their modules remain present in code.

Core code is grouped by responsibility:

- `App/` owns launch and scene wiring.
- `Core/` owns persistence, CloudKit status, HealthKit, notifications, design tokens, and utilities.
- `Models/` owns Swift enums used by UI and persistence helpers.
- `Screens/` owns UIKit view controllers and view models.
- `Resources/` owns assets, launch screen, Info.plist, entitlements, and Core Data model.

## Persistence

Core Data is the local source of truth. `PersistenceController` uses `NSPersistentCloudKitContainer` with the `Mountainward` model name, automatic remote-change merging, a merge-by-property object-trump policy, history tracking, and remote-change notifications. The default store targets CloudKit private database sync when the required iCloud entitlements are enabled in Xcode. A preview/in-memory store is also available for tests and previews of future UIKit screens.

Entities follow the requested MVP model:

- `OutdoorSession`
- `RouteAttempt`
- `ClimbProject`
- `BetaNote`
- `TripPlan`
- `GearItem`
- `PackingItem`

Creation helpers set `id`, `createdAt`, and `updatedAt`; save paths include error handling. The first version keeps relationships simple and optional where appropriate so users can create logs, projects, trips, packing items, and gear independently.

## UI

The visual system is restrained and outdoors-oriented: system background with a warm off-white fallback, deep green primary color, warm orange accent, dark primary text, gray secondary text, generous spacing, and compact cards. UIKit code layout uses Auto Layout, `UIStackView`, `UITableView`, and form-like grouped table sections. LaunchScreen may remain storyboard-based, but primary screens are code-built UIKit.

Home reads Core Data summaries and shows:

- Title and slogan.
- Next action card.
- Recent record card.
- Current project card.
- Pending trip card.
- Weekly overview card.

List modules expose empty states and add buttons. New-item screens use UIKit forms and save directly through the persistence controller.

## Integrations

`HealthKitManager` is present but never requests permission on app launch. Settings links to a Health permission screen explaining why Mountainward reads steps, distance, activity energy, workouts, flights climbed, and heart rate. Writing HealthKit data remains intentionally disabled.

`NotificationManager` wraps local notification authorization, status reads, reminder scheduling, and cancellation. Settings links to a notification screen; reminders include reflection, trip packing, project retry, and weekly summary messages.

CloudKit status is documented and represented in Settings. Real CloudKit sync requires Apple Developer account configuration, device testing, iCloud login, and matching entitlements.

## Testing And Verification

The first pass adds focused unit tests for value-level behavior that can run without UI automation:

- Date formatter stability.
- Notification type identifiers and sample copy.
- Persistence in-memory stack loads and can create key MVP entities.

Full acceptance is verified with `xcodebuild` against an iOS simulator destination. README documents manual capabilities and real-device requirements.

