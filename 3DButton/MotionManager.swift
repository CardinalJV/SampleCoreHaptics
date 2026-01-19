//
//  MotionManager.swift
//  3DButton
//
//  Created by Viranaiken Jessy on 14/01/26.
//

import CoreMotion
import SwiftUI

@Observable
class MotionManager {
    private var motionManager = CMMotionManager()
    
    var x = 0.0
    var y = 0.0
    
    init() {
        motionManager.startDeviceMotionUpdates(to: .main) { [weak self] data, error in
            guard let motion = data?.attitude else { return }
            self?.x = motion.roll
            self?.y = motion.pitch
        }
    }
}
