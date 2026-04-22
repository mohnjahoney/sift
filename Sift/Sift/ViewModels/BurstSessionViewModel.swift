import Combine
import Foundation
import Photos

@MainActor
final class BurstSessionViewModel: ObservableObject {
    @Published private(set) var stack: [PhotoItem]
    @Published private(set) var bench: [PhotoItem]
    @Published private(set) var rejected: [PhotoItem]

    var champion: PhotoItem? {
        bench.last
    }

    init(assets: [PHAsset]) {
        stack = assets.map { PhotoItem(asset: $0) }
        bench = []
        rejected = []
    }

    func rejectChallenger() {
        guard var challenger = popNextChallenger(actionName: "rejectChallenger") else {
            return
        }

        challenger.state = .rejected
        rejected.append(challenger)
        logState(actionName: "rejectChallenger")
    }

    func promoteChallenger() {
        guard var challenger = popNextChallenger(actionName: "promoteChallenger") else {
            return
        }

        if var currentChampion = bench.popLast() {
            currentChampion.state = .rejected
            rejected.append(currentChampion)
        }

        challenger.state = .candidate
        bench.append(challenger)
        logState(actionName: "promoteChallenger")
    }

    func keepBoth() {
        guard var challenger = popNextChallenger(actionName: "keepBoth") else {
            return
        }

        challenger.state = .candidate
        bench.append(challenger)
        logState(actionName: "keepBoth")
    }

    func nextChallenger() -> PhotoItem? {
        stack.first
    }

    func hasMoreItems() -> Bool {
        !stack.isEmpty
    }

    func debugDescription() -> String {
        """
        BurstSessionViewModel(
          champion: \(champion?.id ?? "nil"),
          stack: \(stack.map(\.id)),
          bench: \(bench.map(\.id)),
          rejected: \(rejected.map(\.id))
        )
        """
    }

    private func popNextChallenger(actionName: String) -> PhotoItem? {
        guard !stack.isEmpty else {
            print("\(actionName): no challenger available")
            logState(actionName: actionName)
            return nil
        }

        return stack.removeFirst()
    }

    private func logState(actionName: String) {
        print(
            """
            \(actionName):
              champion id: \(champion?.id ?? "nil")
              stack count: \(stack.count)
              bench count: \(bench.count)
              rejected count: \(rejected.count)
            """
        )
    }
}
