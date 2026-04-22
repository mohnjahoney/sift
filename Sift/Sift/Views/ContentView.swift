import SwiftUI

struct ContentView: View {
    @ObservedObject var viewModel: PhotoLibraryViewModel

    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading {
                    ProgressView("Loading Photos...")
                        .controlSize(.large)
                } else if let message = viewModel.message {
                    ContentUnavailableView(
                        "Photo Bursts",
                        systemImage: "photo.on.rectangle",
                        description: Text(message)
                    )
                } else {
                    VStack(alignment: .leading, spacing: 16) {
                        if let testBurst = viewModel.bursts.first(where: { $0.photoCount > 1 }) {
                            BurstSessionDebugView(burst: testBurst)
                        }

                        burstList
                    }
                }
            }
            .navigationTitle("Sift")
            .toolbar {
                Button("Reload") {
                    viewModel.loadPhotoBursts()
                }
            }
        }
        .task {
            viewModel.loadPhotoBursts()
        }
    }

    private var burstList: some View {
        List(viewModel.bursts) { burst in
            VStack(alignment: .leading, spacing: 4) {
                Text(burst.displayID)
                    .font(.headline)
                    .lineLimit(1)
                    .help(burst.id)

                Text("\(burst.photoCount) photos")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            .padding(.vertical, 4)
        }
        .overlay {
            if viewModel.bursts.isEmpty {
                ContentUnavailableView(
                    "No Bursts Found",
                    systemImage: "rectangle.stack",
                    description: Text("No photo assets with burst identifiers were found.")
                )
            }
        }
    }
}

private struct BurstSessionDebugView: View {
    @StateObject private var sessionViewModel: BurstSessionViewModel

    init(burst: Burst) {
        _sessionViewModel = StateObject(
            wrappedValue: BurstSessionViewModel(assets: burst.assets)
        )
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Button("Reject") {
                    guard sessionViewModel.hasMoreItems() else {
                        return
                    }

                    sessionViewModel.rejectChallenger()
                }
                .disabled(!sessionViewModel.hasMoreItems())

                Button("Promote") {
                    guard sessionViewModel.hasMoreItems() else {
                        return
                    }

                    sessionViewModel.promoteChallenger()
                }
                .disabled(!sessionViewModel.hasMoreItems())

                Button("Keep Both") {
                    guard sessionViewModel.hasMoreItems() else {
                        return
                    }

                    sessionViewModel.keepBoth()
                }
                .disabled(!sessionViewModel.hasMoreItems())
            }

            VStack(alignment: .leading, spacing: 4) {
                Text("Stack count: \(sessionViewModel.stack.count)")
                Text("Bench count: \(sessionViewModel.bench.count)")
                Text("Rejected count: \(sessionViewModel.rejected.count)")
                Text("Current champion id: \(sessionViewModel.champion?.id ?? "None")")
                Text("Next challenger id: \(sessionViewModel.nextChallenger()?.id ?? "None")")
            }
            .font(.system(.body, design: .monospaced))
            .textSelection(.enabled)
        }
        .padding()
    }
}
