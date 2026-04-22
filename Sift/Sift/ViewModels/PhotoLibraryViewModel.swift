import Foundation
import Photos

@MainActor
final class PhotoLibraryViewModel: ObservableObject {
    @Published private(set) var bursts: [Burst] = []
    @Published private(set) var isLoading = false
    @Published private(set) var authorizationStatus: PHAuthorizationStatus
    @Published private(set) var message: String?

    init() {
        authorizationStatus = PHPhotoLibrary.authorizationStatus(for: .readWrite)
    }

    func loadPhotoBursts() {
        isLoading = true
        message = nil

        let status = PHPhotoLibrary.authorizationStatus(for: .readWrite)
        authorizationStatus = status
        print("Photo authorization status: \(Self.authorizationStatusDescription(status))")
        handleAuthorizationStatus(status)
    }

    private func handleAuthorizationStatus(_ status: PHAuthorizationStatus) {
        switch status {
        case .authorized, .limited:
            fetchBursts()
        case .notDetermined:
            requestPhotoAccess()
        case .denied:
            finishLoadingWithMessage("Photos access is denied. Enable access in System Settings to load bursts.")
        case .restricted:
            finishLoadingWithMessage("Photos access is restricted on this Mac.")
        @unknown default:
            finishLoadingWithMessage("Photos access is unavailable.")
        }
    }

    private func requestPhotoAccess() {
        PHPhotoLibrary.requestAuthorization(for: .readWrite) { [weak self] status in
            Task { @MainActor in
                self?.authorizationStatus = status
                print("Photo authorization status after request: \(Self.authorizationStatusDescription(status))")
                self?.handleAuthorizationStatus(status)
            }
        }
    }

    private func fetchBursts() {
        Task {
            let bursts = await Self.fetchImageBursts()

            self.bursts = bursts
            self.isLoading = false
            self.message = bursts.isEmpty ? "No bursts found." : nil
            print("Loaded Photos library scan: \(bursts.count) bursts ready for display")
        }
    }

    private func finishLoadingWithMessage(_ message: String) {
        bursts = []
        isLoading = false
        self.message = message
    }

    nonisolated private static func fetchImageBursts() async -> [Burst] {
        await Task.detached(priority: .userInitiated) {
            logPhotoLibraryAccess()

            let fetchOptions = PHFetchOptions()
            fetchOptions.predicate = NSPredicate(
                format: "mediaType == %d",
                PHAssetMediaType.image.rawValue
            )

            let result = PHAsset.fetchAssets(with: fetchOptions)
            print("Fetched \(result.count) image assets")

            var groupedAssets: [String: [PHAsset]] = [:]
            result.enumerateObjects { asset, _, _ in
                guard let burstIdentifier = asset.burstIdentifier else {
                    return
                }

                groupedAssets[burstIdentifier, default: []].append(asset)
            }

            let bursts = groupedAssets
                .map { Burst(id: $0.key, assets: $0.value) }
                .sorted { lhs, rhs in
                    lhs.id.localizedStandardCompare(rhs.id) == .orderedAscending
                }

            print("Found \(bursts.count) bursts")
            return bursts
        }.value
    }

    nonisolated private static func logPhotoLibraryAccess() {
        _ = PHPhotoLibrary.shared()
        print("Accessing Photos library: System Photo Library via PHPhotoLibrary.shared()")
        print("Photos library location: unavailable through PhotoKit")
    }

    private static func authorizationStatusDescription(_ status: PHAuthorizationStatus) -> String {
        switch status {
        case .authorized:
            return "authorized"
        case .limited:
            return "limited"
        case .denied:
            return "denied"
        case .notDetermined:
            return "notDetermined"
        case .restricted:
            return "restricted"
        @unknown default:
            return "unknown"
        }
    }
}
