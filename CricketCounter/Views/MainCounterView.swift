import SwiftUI

struct MainCounterView: View {
    @EnvironmentObject var counterModel:  CricketCounterModel
    @EnvironmentObject var settingsModel: SettingsModel

    @State private var isUmpiringModePresented = false
    @State private var isShowingSettings     = false

    var body: some View {
        NavigationView {
            ZStack {
                AnimatedBackgroundView()
                content
            }
            .navigationTitle("Cricket Counter")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button { isShowingSettings = true }
                    label: { Image(systemName: "gearshape") }
                }
            }
            .sheet(isPresented: $isShowingSettings) {
                SettingsView()
                    .environmentObject(settingsModel)
                    .environmentObject(counterModel)
            }
            .fullScreenCover(isPresented: $isUmpiringModePresented) {
                UmpiringModeView(isPresented: $isUmpiringModePresented)
                    .environmentObject(settingsModel)
                    .environmentObject(counterModel)
            }
        }
    }

    @ViewBuilder
    private var content: some View {
        ScrollView {
            VStack(spacing: 20) {
                Button("Start Umpiring Mode") {
                    isUmpiringModePresented = true
                }
                .buttonStyle(.borderedProminent)
                .padding(.horizontal)

                VStack {
                    Text("Target: \(settingsModel.targetRuns)")
                        .font(.largeTitle).bold()
                    Text("Overs: \(settingsModel.totalOvers)")
                        .font(.headline).foregroundColor(.secondary)
                }

                OverProgressView()
                    .environmentObject(counterModel)
                    .environmentObject(settingsModel)

                LazyVGrid(
                    columns: [GridItem(.flexible()), GridItem(.flexible())],
                    spacing: 20
                ) {
                    CounterCardView(
                        count: counterModel.runs,
                        icon:  Image(systemName: "bitcoinsign.circle"),
                        subtitle: "Runs",
                        onIncrement: { counterModel.incrementRuns() },
                        onDecrement: { counterModel.decrementRuns() },
                        canDecrement: counterModel.runs > 0,
                        isActive: true
                    )

                    CounterCardView(
                        count: counterModel.wickets,
                        icon:  Image(systemName: "flag.fill"),
                        subtitle: "Wickets",
                        onIncrement: { counterModel.incrementWickets() },
                        onDecrement: { counterModel.decrementWickets() },
                        canDecrement: counterModel.wickets > 0,
                        isActive: true
                    )

                    CounterCardView(
                        count: counterModel.balls,
                        icon:  Image(systemName: "circle.fill"),
                        subtitle: "Balls",
                        onIncrement: { counterModel.incrementBalls() },
                        onDecrement: { counterModel.decrementBalls() },
                        canDecrement: counterModel.balls > 0,
                        isActive: true
                    )
                }
                .padding(.horizontal)

                Button { counterModel.incrementBalls() } label: {
                    Image("ball")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 100, height: 100)
                }

                HStack(spacing: 20) {
                    Button("Reset Counters") { counterModel.resetCounters() }
                        .buttonStyle(.bordered)
                    Button("End Session")    { counterModel.endSession() }
                        .buttonStyle(.bordered)
                }
                .padding(.horizontal)
            }
            .padding(.vertical)
        }
    }
}
