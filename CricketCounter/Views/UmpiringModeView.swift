import SwiftUI

struct UmpiringModeView: View {
    @EnvironmentObject var counterModel:  CricketCounterModel
    @EnvironmentObject var settingsModel: SettingsModel

    @Binding var isPresented: Bool

    var body: some View {
        ZStack {
            Color.black.edgesIgnoringSafeArea(.all)
            VStack(spacing: 20) {
                let overs = counterModel.balls / settingsModel.ballsPerOver
                let balls = counterModel.balls % settingsModel.ballsPerOver

                Text("\(overs).\(balls)")
                    .font(.system(size: 120, weight: .bold))
                    .foregroundColor(.white)

                Text("Balls left: \((settingsModel.ballsPerOver - 1) - balls)")
                    .foregroundColor(.white)
            }
        }
        .onAppear {
            UIApplication.shared.isIdleTimerDisabled = true
        }
        .onDisappear {
            UIApplication.shared.isIdleTimerDisabled = false
        }
    }
}
