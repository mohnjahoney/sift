import Foundation
import Photos

struct Burst: Identifiable {
    let id: String
    let assets: [PHAsset]

    var photoCount: Int {
        assets.count
    }

    var displayID: String {
        guard id.count > 18 else {
            return id
        }

        let prefix = id.prefix(8)
        let suffix = id.suffix(6)
        return "\(prefix)...\(suffix)"
    }
}
