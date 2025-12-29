import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var settingsModel: SettingsModel
    @EnvironmentObject var counterModel:  CricketCounterModel
    @Environment(\.presentationMode) private var presentationMode

    var body: some View {
        NavigationView {
            Form {
                Section("Appearance") {
                    Toggle("Dark Mode", isOn: $settingsModel.darkMode)
                    Toggle("Keep Screen Awake", isOn: $settingsModel.keepScreenAwake)
                }
                Section("Match Configuration") {
                    Stepper("Target Runs: \(settingsModel.targetRuns)",
                            value: $settingsModel.targetRuns,
                            in: 1...1000)
                    Stepper("Total Overs: \(settingsModel.totalOvers)",
                            value: $settingsModel.totalOvers,
                            in: 1...50)
                    Stepper("Balls per Over: \(settingsModel.ballsPerOver)",
                            value: $settingsModel.ballsPerOver,
                            in: 1...12)
                }
                Section {
                    Button("Reset All Counters") {
                        counterModel.resetCounters()
                    }
                }
            }
            .navigationTitle("Settings")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Done") {
                        presentationMode.wrappedValue.dismiss()
                    }
                }
            }
        }
    }
}
