import SwiftUI

@main
struct SiftApp: App {
    @StateObject private var viewModel = PhotoLibraryViewModel()

    var body: some Scene {
        WindowGroup {
            ContentView(viewModel: viewModel)
                .frame(minWidth: 520, minHeight: 420)
        }
    }
}
