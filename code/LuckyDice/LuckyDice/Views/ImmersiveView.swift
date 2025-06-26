//
//  ImmersiveView.swift
//  LuckyDice
//
//  Created by Pawara Navojith on 22/06/2025.
//

import SwiftUI
import RealityKit
import RealityKitContent

let diceMap = [
    [1, 6],
    [4, 3],
    [2, 5]
]

struct ImmersiveView: View {
    @Environment(\.dismissWindow) var dismisWindow
    var diceData: DiceData
    @Binding var score: Int
    @Binding var isGameOver: Bool
    @State private var droppedDice: Bool = false
    @State private var map: GameMap?
    @Binding var selectedDirection: Direction
    @Binding var isControllerEnabled: Bool
    @Binding var currentRollID: UUID?
    
    var body: some View {
        RealityView { content in
            let floor = ModelEntity(mesh: .generatePlane(width: 50, depth:50), materials:  [OcclusionMaterial()])
            floor.generateCollisionShapes(recursive: false)
            floor.components[PhysicsBodyComponent.self] = .init(
                massProperties: .default,
                mode: .static
            )
            content.add(floor)
            
            guard let gameScene = try? await Entity(named: "Game") else {
                print("Failed to load game scene")
                return
            }
            
            guard let carModel = gameScene.findEntity(named: "Car") else {
                print("Failed to load Car model")
                return
            }
            
            guard let blueTileModel = gameScene.findEntity(named: "BlueTile") else {
                print("Failed to load Blue Tile model")
                return
            }
            
            guard let blackTileModel = gameScene.findEntity(named: "BlackTile") else {
                print("Failed to load Black Tile model")
                return
            }
            
            guard let redTileModel = gameScene.findEntity(named: "RedTile") else {
                print("Failed to load Red Tile model")
                return
            }
            
            map = GameMap(content: content, size: 5, redTile: redTileModel, blueTile: blueTileModel, blackTile: blackTileModel, car: carModel)
            
            if let compassModel = gameScene.findEntity(named: "Compass") {
                let compass = compassModel.clone(recursive: true)
                compass.scale = [0.005, 0.005, 0.005]
                compass.position = SIMD3<Float>(Float(-1), 0, Float(-1))
                let yaw = simd_quatf(angle: -.pi/2, axis: [0, 1, 0])   // Rotate around Y
                let roll = simd_quatf(angle: .pi/2, axis: [0, 0, 1])  // Rotate around Z
                compass.transform.rotation = yaw * roll
                content.add(compass)
            }
            
            if let diceModel = try? await Entity(named: "dice"),
                let dice = diceModel.children.first?.children.first,
                let environment = try? await EnvironmentResource(named: "studio") {
                dice.scale = [0.1, 0.1, 0.1]
                dice.position.y = 0.5
                dice.position.z = -1
                
                dice.generateCollisionShapes(recursive: false)
                dice.components.set(InputTargetComponent())
                
                dice.components.set(ImageBasedLightComponent(source: .single(environment)))
                dice.components.set(ImageBasedLightReceiverComponent(imageBasedLight: dice))
                dice.components.set(GroundingShadowComponent(castsShadow: true))
                
                dice.components[PhysicsBodyComponent.self] = .init(PhysicsBodyComponent(
                    massProperties: .default,
                    material: .generate(staticFriction: 0.8, dynamicFriction: 0.5, restitution: 0.1),
                    mode: .dynamic
                ))
                dice.components[PhysicsMotionComponent.self] = .init()
                
                content.add(dice)
                
                let _ = content.subscribe(to: SceneEvents.Update.self) { event in
                    guard droppedDice else { return }
                    guard let diceMotion = dice.components[PhysicsMotionComponent.self] else { return }
                    
                    if simd_length(diceMotion.linearVelocity) < 0.1 && simd_length(diceMotion.angularVelocity) < 0.1 {
                        let xDirection = dice.convert(direction: SIMD3(x:1, y:0, z:0), to: nil)
                        let zDirection = dice.convert(direction: SIMD3(x:0, y:0, z:1), to: nil)
                        let yDirection = dice.convert(direction: SIMD3(x:0, y:1, z:0), to: nil)
                        
                        let greatestDirection = [
                            0: xDirection.y,
                            1: yDirection.y,
                            2: zDirection.y
                        ].sorted(by: { abs($0.1) > abs($1.1) })[0]
                        
                        diceData.rolledNumber = diceMap[greatestDirection.key][greatestDirection.value > 0 ? 0 : 1]
                    }
                }
            }
            
            
        }
        .gesture(dragGesture)
        .onChange(of: currentRollID) { _,_ in
            map?.carMoveForward(diceData.rolledNumber, turningTo: selectedDirection)
        }
        .onChange(of: map?.isGameOver) { _, newValue in
            if let isGameOverFromMap = newValue {
                if isGameOverFromMap == true {
                    isGameOver = isGameOverFromMap
                    dismisWindow(id: "controls")
                }
            }
        }
        .onChange(of: map?.carPosition) { oldValue, newValue in
            guard let oldPos = oldValue, let newPos = newValue else { return }
            if (newPos.col != oldPos.col || newPos.row != oldPos.row) && !isGameOver {
                score += 1
            }
        }

    }
    
    var dragGesture: some Gesture {
        DragGesture()
            .targetedToAnyEntity()
            .onChanged { value in
                value.entity.position = value.convert(value.location3D, from: .local, to: value.entity.parent!)
                value.entity.components[PhysicsBodyComponent.self]?.mode = .kinematic
                isControllerEnabled = true
            }
            .onEnded { value in
                value.entity.components[PhysicsBodyComponent.self]?.mode = .dynamic

                if var motion = value.entity.components[PhysicsMotionComponent.self] {
                    let randomTorque = SIMD3<Float>(
                        Float.random(in: -3...3),
                        Float.random(in: -3...3),
                        Float.random(in: -3...3)
                    )
                    motion.angularVelocity += randomTorque
                    value.entity.components.set(motion)
                }

                if !droppedDice {
                    Timer.scheduledTimer(withTimeInterval: 1, repeats: false) { _ in
                        droppedDice = true
                    }
                }
                
            }
    }
}
