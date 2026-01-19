//
//  HapticManager.swift
//  3DButton
//
//  Created by Viranaiken Jessy on 19/01/26.
//

import Foundation
import CoreHaptics

class HapticManager {
    
    private var engine: CHHapticEngine?
    
    init() {
        do {
            engine = try CHHapticEngine()
            try engine?.start()
        } catch {
            print("Haptic engine not available")
        }
    }
    
    func customHaptic() {
        /// Will verify the availability of the haptic engines
        guard CHHapticEngine.capabilitiesForHardware().supportsHaptics else { return }
        /// Init a sharp haptic event
        let sharpClick = CHHapticEvent(eventType: .hapticTransient, parameters: [CHHapticEventParameter(parameterID: .hapticIntensity, value: 1.0), CHHapticEventParameter(parameterID: .hapticSharpness, value: 0.1)], relativeTime: 0)
        /// Init a continuous haptic event
        let continuous = CHHapticEvent(eventType: .hapticContinuous, parameters: [CHHapticEventParameter(parameterID: .hapticIntensity, value: 0.5), CHHapticEventParameter(parameterID: .hapticSharpness, value: 0.3)], relativeTime: 0.02, duration: 0.4)
        /// Init a fade out haptic event
        let fadeOut = CHHapticParameterCurve(parameterID: .hapticIntensityControl, controlPoints: [CHHapticParameterCurve.ControlPoint(relativeTime: 0.02, value: 0.5), CHHapticParameterCurve.ControlPoint(relativeTime: 0.42, value: 0.0)], relativeTime: 0)
        
        do {
            let pattern = try CHHapticPattern(events: [sharpClick], parameterCurves: [fadeOut])
            let player = try engine?.makePlayer(with: pattern)
            try player?.start(atTime: 0)
        } catch {
            print("Error during the haptic playing: \(error.localizedDescription)")
        }
        
    }
    
    func customHaptic2() {
        /// Will verify the availability of the haptic engines
        guard CHHapticEngine.capabilitiesForHardware().supportsHaptics else { return }
        /// Init a sharp haptic event
        let sharpClick = CHHapticEvent(eventType: .hapticTransient, parameters: [CHHapticEventParameter(parameterID: .hapticIntensity, value: 1.0), CHHapticEventParameter(parameterID: .hapticSharpness, value: 1.0)], relativeTime: 0)
        /// Init a continuous haptic event
        let continuous = CHHapticEvent(eventType: .hapticContinuous, parameters: [CHHapticEventParameter(parameterID: .hapticIntensity, value: 0.5), CHHapticEventParameter(parameterID: .hapticSharpness, value: 0.3)], relativeTime: 0.02, duration: 0.4)
        /// Init a fade out haptic event
        let fadeOut = CHHapticParameterCurve(parameterID: .hapticIntensityControl, controlPoints: [CHHapticParameterCurve.ControlPoint(relativeTime: 0.02, value: 0.5), CHHapticParameterCurve.ControlPoint(relativeTime: 0.42, value: 0.0)], relativeTime: 0)
        
        do {
            let pattern = try CHHapticPattern(events: [sharpClick], parameterCurves: [fadeOut])
            let player = try engine?.makePlayer(with: pattern)
            try player?.start(atTime: 0)
        } catch {
            print("Error during the haptic playing: \(error.localizedDescription)")
        }
        
    }
    
    func customHaptic3() {
        /// Will verify the availability of the haptic engines
        guard CHHapticEngine.capabilitiesForHardware().supportsHaptics else { return }
        /// Init a sharp haptic event
        let sharpClick = CHHapticEvent(eventType: .hapticTransient, parameters: [CHHapticEventParameter(parameterID: .hapticIntensity, value: 1.0), CHHapticEventParameter(parameterID: .hapticSharpness, value: 1.0)], relativeTime: 0)
        /// Init a continuous haptic event
        let continuous = CHHapticEvent(eventType: .hapticContinuous, parameters: [CHHapticEventParameter(parameterID: .hapticIntensity, value: 1.0), CHHapticEventParameter(parameterID: .hapticSharpness, value: 1.0)], relativeTime: 0.02, duration: 0.4)
        /// Init a fade out haptic event
        let fadeOut = CHHapticParameterCurve(parameterID: .hapticIntensityControl, controlPoints: [CHHapticParameterCurve.ControlPoint(relativeTime: 0.02, value: 0.5), CHHapticParameterCurve.ControlPoint(relativeTime: 0.42, value: 0.0)], relativeTime: 0)
        
        do {
            let pattern = try CHHapticPattern(events: [continuous], parameterCurves: [fadeOut])
            let player = try engine?.makePlayer(with: pattern)
            try player?.start(atTime: 0)
        } catch {
            print("Error during the haptic playing: \(error.localizedDescription)")
        }
        
    }
}
