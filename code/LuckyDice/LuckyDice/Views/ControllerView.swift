//
//  ControllerView.swift
//  LuckyDice
//
//  Created by Pawara Navojith on 25/06/2025.
//

import SwiftUI

struct ControllerView: View {
    @Binding var selectedDirection: Direction
    @Binding var isControllerEnabled: Bool
    @Binding var currentRollID: UUID?
    
    var body: some View {
        VStack {
            if !isControllerEnabled {
                Text("Roll the Dice")
                    .font(.extraLargeTitle)
            } else {
                Text("Select the Direction")
                    .font(.extraLargeTitle)
                HStack {
                    Spacer()
                    Button("North") {
                        selectedDirection = .north
                        currentRollID = UUID()
                        isControllerEnabled = false
                    }
                    Spacer()
                }
                HStack {
                    Button("West") {
                        selectedDirection = .west
                        currentRollID = UUID()
                        isControllerEnabled = false
                    }
                    Button("East") {
                        selectedDirection = .east
                        currentRollID = UUID()
                        isControllerEnabled = false
                    }
                }
                HStack {
                    Spacer()
                    Button("South") {
                        selectedDirection = .south
                        currentRollID = UUID()
                        isControllerEnabled = false
                    }
                    Spacer()
                }
            }
        }
    }
}

