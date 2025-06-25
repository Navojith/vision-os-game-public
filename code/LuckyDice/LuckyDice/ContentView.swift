//
//  ContentView.swift
//  LuckyDice
//
//  Created by Pawara Navojith on 22/06/2025.
//

import SwiftUI
import RealityKit
import RealityKitContent

struct ContentView: View {
    @State private var isPlaying: Bool = false
    @Binding var score: Int
    @Binding var isGameOver: Bool
    var diceData: DiceData
    
    var body: some View {
        VStack {
            Text("LuckyDice")
                .font(.extraLargeTitle)
            if !isPlaying {
                ToggleImmersiveSpaceButton(isPlaying: $isPlaying, replay: false, isGameOver: $isGameOver, score: $score)
            } else if isPlaying && !isGameOver {
                ToggleImmersiveSpaceButton(isPlaying: $isPlaying, replay: false, isGameOver: $isGameOver, score: $score)
                Text("Score: \(score)")
                    .font(.largeTitle)
                if diceData.rolledNumber != 0 {
                    Text("Dice Rolled: \(diceData.rolledNumber)")
                        .font(.title3)
                }
            } else if isGameOver {
                Text("Game Over")
                    .font(.largeTitle)
                Text("Score: \(score)")
                    .font(.title)
                ToggleImmersiveSpaceButton(isPlaying: $isPlaying, replay: true, isGameOver: $isGameOver, score: $score)
            }
        }
        .padding()
        .onChange(of: isPlaying) { _,_ in
            score = 0
        }
    }
}

