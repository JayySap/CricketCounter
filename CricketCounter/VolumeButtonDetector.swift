// VolumeButtonDetector.swift
import SwiftUI
import MediaPlayer
import Combine
import AVFoundation

/// Embed this view in your SwiftUI hierarchy to hide the system volume HUD.
struct HiddenVolumeView: UIViewRepresentable {
    func makeUIView(context: Context) -> MPVolumeView { MPVolumeView(frame: .zero) }
    func updateUIView(_ uiView: MPVolumeView, context: Context) {}
}

/// Detects hardware volume button presses via KVO on AVAudioSession.outputVolume.
class VolumeButtonDetector: NSObject, ObservableObject {
    let volumeUpPressed = PassthroughSubject<Void, Never>()
    let volumeDownPressed = PassthroughSubject<Void, Never>()

    private let audioSession = AVAudioSession.sharedInstance()
    private var volumeView = MPVolumeView(frame: .zero)
    private var volumeSlider: UISlider?
    private var initialVolume: Float = 0.5
    private var lastPress: TimeInterval = 0
    private let debounce: TimeInterval = 0.2

    override init() {
        super.init()
        for view in volumeView.subviews {
            if let slider = view as? UISlider { volumeSlider = slider; break }
        }
    }

    /// Call in onAppear to begin listening.
    func start() {
        observeVolume()
        configureSession()
    }

    /// Call in onDisappear to stop listening.
    func stop() {
        audioSession.removeObserver(self, forKeyPath: "outputVolume")
        try? audioSession.setActive(false)
    }

    private func configureSession() {
        do {
            try audioSession.setCategory(.playback, mode: .default, options: .duckOthers)
            try audioSession.setActive(true)
            initialVolume = audioSession.outputVolume
        } catch {
            print("AudioSession error:", error)
        }
    }

    private func observeVolume() {
        audioSession.addObserver(self,
                                 forKeyPath: "outputVolume",
                                 options: [.old, .new],
                                 context: nil)
    }

    override func observeValue(forKeyPath keyPath: String?, of object: Any?, change: [NSKeyValueChangeKey : Any]?, context: UnsafeMutableRawPointer?) {
        guard keyPath == "outputVolume",
              let oldVal = (change?[.oldKey] as? NSNumber)?.floatValue,
              let newVal = (change?[.newKey] as? NSNumber)?.floatValue else { return }

        let now = Date.timeIntervalSinceReferenceDate
        guard now - lastPress > debounce else { return }
        lastPress = now

        if newVal > oldVal { volumeUpPressed.send(()) }
        else if newVal < oldVal { volumeDownPressed.send(()) }

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.01) {
            self.volumeSlider?.value = self.initialVolume
        }
    }
}
