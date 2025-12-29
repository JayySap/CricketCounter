import Foundation
import Combine

class CricketCounterModel: ObservableObject {
    @Published var runs: Int = 0
    @Published var wickets: Int = 0
    @Published var balls: Int = 0

    // Computed overs if you need it elsewhere:
    var overs: Int {
        balls /  SettingsModel().ballsPerOver
    }

    func incrementRuns()   { runs += 1 }
    func decrementRuns()   { if runs > 0 { runs -= 1 } }
    func incrementWickets(){ wickets += 1 }
    func decrementWickets(){ if wickets > 0 { wickets -= 1 } }
    func incrementBalls()  { balls += 1 }
    func decrementBalls()  { if balls > 0 { balls -= 1 } }
    func resetCounters()   { runs = 0; wickets = 0; balls = 0 }
    func endSession()      { resetCounters() }
}
