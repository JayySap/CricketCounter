# Cricket Counter

A native iOS app for tracking cricket match statistics in real-time. Perfect for umpires, scorers, and cricket enthusiasts who want a simple, elegant way to keep track of runs, wickets, and overs during a match.

## Features

- **Real-time Score Tracking**: Track runs, wickets, and balls with intuitive counter cards
- **Umpiring Mode**: Full-screen display optimized for on-field use with large, easy-to-read over count
- **Customizable Match Settings**:
  - Set target runs (1-1000)
  - Configure total overs (1-50)
  - Adjust balls per over (1-12) - great for training or modified formats
- **Over Progress Visualization**: Visual representation of current over progress
- **Dark Mode Support**: Toggle between light and dark themes
- **Screen Wake Lock**: Option to keep screen awake during umpiring
- **Animated Background**: Elegant gradient background for modern aesthetics

## Screenshots

*Coming soon*

## Requirements

- iOS 15.0+
- Xcode 14.0+
- Swift 5.0+

## Installation

1. Clone the repository:
   ```bash
   git clone https://github.com/yourusername/CricketCounter.git
   ```

2. Open the project in Xcode:
   ```bash
   cd CricketCounter
   open CricketCounter76.xcodeproj
   ```

3. Build and run on your simulator or device

## Project Structure

```
CricketCounter/
├── CricketCounterApp.swift      # App entry point
├── ContentView.swift            # Root view with navigation
├── CricketCounterModel.swift    # Core data model for runs, wickets, balls
├── SettingsModel.swift          # Match configuration settings
├── HapticManager.swift          # Haptic feedback utilities
├── VolumeButtonDetector.swift   # Volume button input detection
├── AppColors.swift              # App color definitions
├── Views/
│   ├── MainCounterView.swift    # Main scoring interface
│   ├── CounterCardView.swift    # Reusable counter card component
│   ├── UmpiringModeView.swift   # Full-screen umpiring display
│   ├── SettingsView.swift       # Settings configuration screen
│   ├── OverProgressView.swift   # Visual over progress indicator
│   └── AnimatedBackgroundView.swift # Gradient background
└── Assets.xcassets/             # Images and app icons
```

## Usage

### Basic Scoring
1. Launch the app to see the main counter view
2. Use the **+** and **-** buttons on each card to adjust runs, wickets, and balls
3. Tap the cricket ball image for quick ball counting

### Umpiring Mode
1. Tap **"Start Umpiring Mode"** for a full-screen display
2. Large over count (e.g., "3.4") is displayed for easy visibility
3. Shows balls remaining in the current over
4. Screen stays awake automatically in this mode

### Settings
1. Tap the gear icon in the navigation bar
2. Configure:
   - **Dark Mode**: Toggle app appearance
   - **Keep Screen Awake**: Prevent screen dimming
   - **Target Runs**: Set the match target
   - **Total Overs**: Set match length
   - **Balls per Over**: Customize for different formats
3. Use **"Reset All Counters"** to start fresh

## Architecture

The app follows SwiftUI best practices with:
- **MVVM Pattern**: Separation of views and business logic
- **@StateObject/@EnvironmentObject**: Reactive data flow
- **Combine Framework**: Observable state management

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Acknowledgments

- Built with SwiftUI
- Designed for cricket lovers everywhere

---

Made with love for cricket
