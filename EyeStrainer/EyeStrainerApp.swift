//
//  EyeStrainerApp.swift
//  EyeStrainer
//
//  Created by T M on 26/03/26.
//

import SwiftUI
import AppKit
internal import Combine

@main
struct EyeStrainerApp: App {
    
    static let TIMER = 1200 // 20 minutes in seconds
    static let PAUSE = 20
    
    @State private var timeRemaining = TIMER
    @State private var timerActive = true
    @State private var pause = true
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    var body: some Scene {
        MenuBarExtra {
            // Menu that drops down when you click the icon
            
            Button(timerActive ? "Pause Timer" : "Resume Timer") {
                timerActive.toggle()
            }
            
            Divider()
            
            Button("Reset") {
                timeRemaining = EyeStrainerApp.TIMER
            }
            
            Button("Quit EyeStrainer") {
                NSApplication.shared.terminate(nil)
            }
        } label: {
            // This is the icon that stays in the top bar
            HStack {
                Image(systemName: "eye.fill")
                Text(timeString(timeRemaining))
            }
            .onReceive(timer) { _ in
                if timerActive && timeRemaining > 0 {
                    timeRemaining -= 1
                } else if timeRemaining == 0 {
                    // Reset timer automatically after alert
                    if pause {
                        pause = false
                        timeRemaining = EyeStrainerApp.TIMER
                    } else {
                        pause = true
                        timeRemaining = EyeStrainerApp.PAUSE
                    }
                    triggerAlert()
                }
            }
        }
    }

    // Function to play the sound alert
    func triggerAlert() {
        // "Submarine" is a classic Mac alert sound.
        // Others: "Glass", "Pop", "Bottle", "Frog"
        NSSound(named: "Submarine")?.play()
    }

    // Format 1200 into "mm:ss"
    func timeString(_ totalSeconds: Int) -> String {
        let minutes = totalSeconds / 60
        let seconds = totalSeconds % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
}
