//
//  LuckyDiceApp.swift
//  LuckyDice
//
//  Created by Pawara Navojith on 22/06/2025.
//

import SwiftUI

@Observable
class DiceData {
    var rolledNumber = 0
}

@main
struct LuckyDiceApp: App {
    @State var diceData = DiceData()
    @State private var appModel = AppModel()
    @State private var score: Int = 0
    @State private var isGameOver: Bool = false
    @State private var selectedDirection: Direction = .east
    @State private var isControllerEnabled: Bool = false
    @State private var currentRollID: UUID?
    
    init() {
        BackgroundMusicManager.shared.play()
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView(score: $score, isGameOver: $isGameOver, diceData: diceData, isControllerEnabled: $isControllerEnabled)
                .environment(appModel)
        }
        .defaultSize(width:400, height: 300)

        ImmersiveSpace(id: appModel.immersiveSpaceID) {
            ImmersiveView(diceData: diceData, score: $score, isGameOver: $isGameOver, selectedDirection: $selectedDirection, isControllerEnabled: $isControllerEnabled, currentRollID: $currentRollID)
                .environment(appModel)
                .onAppear {
                    appModel.immersiveSpaceState = .open
                }
                .onDisappear {
                    appModel.immersiveSpaceState = .closed
                }
        }
        .immersionStyle(selection: .constant(.mixed), in: .mixed)
        
        WindowGroup(id: "controls") {
            ControllerView(selectedDirection: $selectedDirection, isControllerEnabled: $isControllerEnabled, currentRollID: $currentRollID)
        }
        .defaultSize(width:500, height: 400)
     }
}
