import CoreHaptics
import UIKit

class HapticManager: ObservableObject {
    static let shared = HapticManager()
    private var hapticEngine: CHHapticEngine?
    
    private init() { // Private init for singleton
        setupHapticEngine()
    }
    
    private func setupHapticEngine() {
        guard CHHapticEngine.capabilitiesForHardware().supportsHaptics else {
            print("Haptics not supported on this device.")
            return
        }
        
        do {
            hapticEngine = try CHHapticEngine()
            try hapticEngine?.start()
            
            hapticEngine?.stoppedHandler = { reason in
                print("Haptic engine stopped: \(reason)")
                // Attempt to restart the engine if it stopped unexpectedly
                // guard reason != .audioSessionInterrupt else { return } // Example: don't restart if due to audio session interrupt
                // do {
                //     try self.hapticEngine?.start()
                // } catch {
                //     print("Failed to restart haptic engine after stop: \(error)")
                // }
            }
            
            hapticEngine?.resetHandler = { [weak self] in
                print("Haptic engine reset. Restarting...")
                do {
                    try self?.hapticEngine?.start()
                } catch {
                    print("Failed to restart haptic engine after reset: \(error)")
                }
            }
            
        } catch {
            print("Haptic engine failed to start or setup: \(error)")
        }
    }
    
    func playLightImpact() {
        guard CHHapticEngine.capabilitiesForHardware().supportsHaptics else { return }
        let impactFeedback = UIImpactFeedbackGenerator(style: .light)
        impactFeedback.prepare()
        impactFeedback.impactOccurred()
    }
    
    func playMediumImpact() {
        guard CHHapticEngine.capabilitiesForHardware().supportsHaptics else { return }
        let impactFeedback = UIImpactFeedbackGenerator(style: .medium)
        impactFeedback.prepare()
        impactFeedback.impactOccurred()
    }
    
    func playHeavyImpact() {
        guard CHHapticEngine.capabilitiesForHardware().supportsHaptics else { return }
        let impactFeedback = UIImpactFeedbackGenerator(style: .heavy)
        impactFeedback.prepare()
        impactFeedback.impactOccurred()
    }
    
    func playCustomPattern() {
        guard let engine = hapticEngine, CHHapticEngine.capabilitiesForHardware().supportsHaptics else { return }
        
        do {
            // Ensure engine is running before playing a pattern.
            // If start() is called on an already running engine, it's a no-op.
            try engine.start()
        } catch {
            print("Failed to start haptic engine for custom pattern: \(error)")
            return
        }

        var events = [CHHapticEvent]()
        let intensity = CHHapticEventParameter(parameterID: .hapticIntensity, value: 1)
        let sharpness = CHHapticEventParameter(parameterID: .hapticSharpness, value: 1)
        let event = CHHapticEvent(eventType: .hapticTransient, parameters: [intensity, sharpness], relativeTime: 0)
        events.append(event)
        
        do {
            let pattern = try CHHapticPattern(events: events, parameters: [])
            let player = try engine.makePlayer(with: pattern)
            try player.start(atTime: CHHapticTimeImmediate)
        } catch {
            print("Custom haptic pattern failed: \(error)")
        }
    }
}
