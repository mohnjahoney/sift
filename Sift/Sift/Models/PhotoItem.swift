import Foundation
import Photos

struct PhotoItem: Identifiable {
    enum State: String {
        case unprocessed
        case candidate
        case rejected
    }

    let id: String
    let asset: PHAsset
    var state: State

    init(asset: PHAsset, state: State = .unprocessed) {
        self.id = asset.localIdentifier
        self.asset = asset
        self.state = state
    }
}
