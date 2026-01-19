//
//  ContentView.swift
//  3DButton
//
//  Created by Viranaiken Jessy on 13/01/26.
//

import SwiftUI

struct ContentView: View {
    
    private let hapticManager = HapticManager()
    
    private let motionManager = MotionManager()
    
    let offset: CGFloat = 5
    
    func action() {
        
    }
    
    @State
    private var counter = 0
    
    var body: some View {
        ZStack {
            Color
                .white
                .ignoresSafeArea(.all)
            ScrollView {
                VStack {
                    
                    VStack {
                        Button("1") {
                            self.hapticManager.customHaptic()
                            self.counter += 1
                        }
                        .buttonStyle(CustomButtonStyle(shadowColor: Color(red: 0.6, green: 0, blue: 0), mainColor: .red))
                        .bold()
                        .font(.largeTitle)
                        .fontDesign(.monospaced)
                        Text(".sharpness1")
                            .font(.subheadline)
                            .bold()
                            .foregroundStyle(Color(.systemGray3))
                    }
                    
                    VStack {
                        Button("2") {
                            self.hapticManager.customHaptic2()
                            self.counter += 1
                        }
                        .buttonStyle(CustomButtonStyle(shadowColor: Color(red: 0/255, green: 64/255, blue: 128/255), mainColor: .blue))
                        .bold()
                        .font(.largeTitle)
                        .fontDesign(.monospaced)
                        Text(".sharpness2")
                            .font(.subheadline)
                            .bold()
                            .foregroundStyle(Color(.systemGray3))
                    }
                    
                    VStack {
                        Button("3") {
                            self.hapticManager.customHaptic3()
                            self.counter += 1
                        }
                        .buttonStyle(CustomButtonStyle(shadowColor: Color(red: 204/255, green: 153/255, blue: 0/255), mainColor: .yellow))
                        .bold()
                        .font(.largeTitle)
                        .fontDesign(.monospaced)
                        Text(".sharpness2")
                            .font(.subheadline)
                            .bold()
                            .foregroundStyle(Color(.systemGray3))
                    }
                }
                .frame(maxWidth: .infinity)
            }
        }
    }
}

struct CustomButtonStyle: ButtonStyle {
    
    private let motionManager = MotionManager()
    
    let shadowColor: Color
    
    let mainColor: Color
    
    func makeBody(configuration: Configuration) -> some View {
        let offset: CGFloat = 10
        ZStack {
            Circle()
                .frame(width: 225)
                .offset(x: motionManager.x * 25, y: motionManager.y * 25)
                .foregroundStyle(.black.opacity(0.5))
                .blur(radius: 15)
            Circle()
                .frame(width: 200)
                .foregroundStyle(self.shadowColor)
                .offset(y: offset)
            Circle()
                .frame(width: 200)
                .foregroundStyle(self.mainColor)
                .offset(y: configuration.isPressed ? offset : 0)
            configuration.label
                .offset(y: configuration.isPressed ? offset : 0)
        }
    }
}

#Preview {
    ContentView()
}
