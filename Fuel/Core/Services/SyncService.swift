import Foundation
import Combine

enum SyncStatus {
    case idle
    case syncing
    case completed
    case failed(Error)
}

@Observable
final class SyncService {
    private(set) var status: SyncStatus = .idle
    private(set) var lastSyncDate: Date?
    private let networkMonitor: NetworkMonitor

    init(networkMonitor: NetworkMonitor = NetworkMonitor()) {
        self.networkMonitor = networkMonitor
    }

    func syncIfNeeded() async {
        guard networkMonitor.isConnected else {
            status = .idle
            return
        }

        status = .syncing

        do {
            // CloudKit sync would happen here
            try await Task.sleep(for: .seconds(0.5))
            lastSyncDate = .now
            status = .completed
        } catch {
            status = .failed(error)
        }
    }

    func forceSync() async {
        status = .syncing
        do {
            try await Task.sleep(for: .seconds(1))
            lastSyncDate = .now
            status = .completed
        } catch {
            status = .failed(error)
        }
    }
}
