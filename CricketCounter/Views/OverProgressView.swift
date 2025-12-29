import SwiftUI

struct OverProgressView: View {
    @EnvironmentObject var counterModel:  CricketCounterModel
    @EnvironmentObject var settingsModel: SettingsModel

    var body: some View {
        let overs = counterModel.balls / settingsModel.ballsPerOver
        let balls = counterModel.balls % settingsModel.ballsPerOver
        Text("Over: \(overs).\(balls)")
            .font(.title)
            .foregroundColor(.white)
            .padding(8)
            .background(Color.black.opacity(0.7))
            .cornerRadius(8)
    }
}
