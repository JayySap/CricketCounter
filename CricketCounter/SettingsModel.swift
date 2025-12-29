import SwiftUI

class SettingsModel: ObservableObject {
    @Published var darkMode: Bool = false
    @Published var keepScreenAwake: Bool = false
    @Published var targetRuns: Int = 100
    @Published var totalOvers: Int = 20
    @Published var ballsPerOver: Int = 6
//    @Published var wickletTarget: Int = 10
}
