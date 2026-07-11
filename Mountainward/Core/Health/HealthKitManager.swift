import Foundation
import HealthKit

final class HealthKitManager {
    static let shared = HealthKitManager()

    private let healthStore = HKHealthStore()

    func isHealthDataAvailable() -> Bool {
        HKHealthStore.isHealthDataAvailable()
    }

    func requestAuthorization(completion: @escaping (Result<Bool, Error>) -> Void) {
        guard isHealthDataAvailable() else {
            completion(.success(false))
            return
        }

        var readTypes = Set<HKObjectType>()
        [HKQuantityTypeIdentifier.stepCount, .distanceWalkingRunning, .activeEnergyBurned, .flightsClimbed, .heartRate]
            .compactMap { HKObjectType.quantityType(forIdentifier: $0) }
            .forEach { readTypes.insert($0) }
        readTypes.insert(HKObjectType.workoutType())

        // Writing HealthKit data is intentionally disabled in the MVP.
        healthStore.requestAuthorization(toShare: [], read: readTypes) { success, error in
            DispatchQueue.main.async {
                if let error { completion(.failure(error)) } else { completion(.success(success)) }
            }
        }
    }

    func fetchTodayStepCount(completion: @escaping (Result<Double, Error>) -> Void) {
        fetchTodaySum(identifier: .stepCount, unit: .count(), completion: completion)
    }

    func fetchTodayWalkingRunningDistance(completion: @escaping (Result<Double, Error>) -> Void) {
        fetchTodaySum(identifier: .distanceWalkingRunning, unit: .meter(), completion: completion)
    }

    func fetchRecentWorkouts(completion: @escaping (Result<[HKWorkout], Error>) -> Void) {
        let sort = NSSortDescriptor(key: HKSampleSortIdentifierStartDate, ascending: false)
        let query = HKSampleQuery(sampleType: .workoutType(), predicate: nil, limit: 20, sortDescriptors: [sort]) { _, samples, error in
            DispatchQueue.main.async {
                if let error { completion(.failure(error)) } else { completion(.success(samples as? [HKWorkout] ?? [])) }
            }
        }
        healthStore.execute(query)
    }

    func fetchLatestHeartRate(completion: @escaping (Result<Double?, Error>) -> Void) {
        guard let type = HKObjectType.quantityType(forIdentifier: .heartRate) else {
            completion(.success(nil))
            return
        }
        let sort = NSSortDescriptor(key: HKSampleSortIdentifierEndDate, ascending: false)
        let query = HKSampleQuery(sampleType: type, predicate: nil, limit: 1, sortDescriptors: [sort]) { _, samples, error in
            DispatchQueue.main.async {
                if let error {
                    completion(.failure(error))
                } else {
                    let value = (samples?.first as? HKQuantitySample)?.quantity.doubleValue(for: HKUnit.count().unitDivided(by: .minute()))
                    completion(.success(value))
                }
            }
        }
        healthStore.execute(query)
    }

    private func fetchTodaySum(identifier: HKQuantityTypeIdentifier, unit: HKUnit, completion: @escaping (Result<Double, Error>) -> Void) {
        guard let type = HKObjectType.quantityType(forIdentifier: identifier) else {
            completion(.success(0))
            return
        }
        let start = Calendar.current.startOfDay(for: Date())
        let predicate = HKQuery.predicateForSamples(withStart: start, end: Date(), options: .strictStartDate)
        let query = HKStatisticsQuery(quantityType: type, quantitySamplePredicate: predicate, options: .cumulativeSum) { _, statistics, error in
            DispatchQueue.main.async {
                if let error { completion(.failure(error)) } else { completion(.success(statistics?.sumQuantity()?.doubleValue(for: unit) ?? 0)) }
            }
        }
        healthStore.execute(query)
    }
}
