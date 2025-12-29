import SwiftUI

struct ContentView: View {
    @StateObject private var counterModel = CricketCounterModel()
    @StateObject private var settingsModel = SettingsModel()
    
    var body: some View {
        NavigationView {
            MainCounterView()
                .environmentObject(counterModel)
                .environmentObject(settingsModel)
        }
        .navigationViewStyle(.stack)
    }
}
