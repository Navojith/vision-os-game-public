//
//  MapView.swift
//  LuckyDice
//
//  Created by Pawara Navojith on 25/06/2025.
//

import SwiftUI
import RealityKit
import RealityKitContent
import Combine

enum CellType {
    case spawn, danger, safe
}

enum Direction {
    case north, south, east, west
}

struct MapCell {
    var id: UUID
    var type: CellType
    var entity: Entity
}

struct CarPosition: Equatable {
    var row: Int
    var col: Int
    var carDirection: Direction
    var carScale:SIMD3<Float> = SIMD3<Float>(1.5, 1.5, 1.5)
}

@Observable
class GameMap {
    var content: RealityViewContent
    var size: Int = 10
    var redTile: Entity
    var blueTile: Entity
    var blackTile: Entity
    var car: Entity
    var map: [[MapCell]] = [[]]
    var carPosition: CarPosition
    var carEntity: Entity?
    var subscriptions: [Cancellable] = []
    var isGameOver: Bool {
        let entityType = map[carPosition.row][carPosition.col].type
        switch entityType {
            case .danger:
                return true
            default:
                return false
        }
    }
    
    
    init(content: RealityViewContent, size: Int, redTile: Entity, blueTile: Entity, blackTile: Entity, car: Entity) {
        self.content = content
        self.size = size
        self.redTile = redTile
        self.blueTile = blueTile
        self.blackTile = blackTile
        self.car = car
        self.carPosition = CarPosition(row: 0, col: 0, carDirection: .south)
        self.map = generateMap(size: size)
    }
    
    func generateMap(size: Int) -> [[MapCell]] {
        var newMap: [[MapCell]] = []
        
        for row in 0..<size {
            var mapRow: [MapCell] = []
            for col in 0..<size {
                var cellType: CellType
                var tileEntity: Entity

                if row == 0 && col == 0 {
                    cellType = .spawn
                    tileEntity = blackTile.clone(recursive: true)
                    
                    let carClone = car.clone(recursive: true)
                    carClone.scale = carPosition.carScale
                    carClone.transform.rotation = simd_quatf(angle: 0, axis: [0, 1, 0])
                    carClone.position = SIMD3<Float>(Float(col), 0.1, Float(row))
                    content.add(carClone)
                    self.carEntity = carClone
                } else {
                    cellType = Bool.random() ? .danger : .safe
                    tileEntity = (cellType == .danger ? redTile : blueTile).clone(recursive: true)
                }

                let bounds = tileEntity.visualBounds(relativeTo: nil)
                tileEntity.scale = SIMD3<Float>(
                    1.0 / bounds.extents.x,
                    1.0,
                    1.0 / bounds.extents.z
                )
                tileEntity.position = SIMD3<Float>(Float(col), 0, Float(row))
                content.add(tileEntity)

                mapRow.append(MapCell(id: UUID(), type: cellType, entity: tileEntity))
            }
            newMap.append(mapRow)
        }

        return newMap
    }
    
    
    @MainActor
    func carMoveForward(_ number: Int, turningTo newDirection: Direction) {
        guard let carEntity = carEntity else { return }

        // Helper to get angle for direction
        func angle(for direction: Direction) -> Float {
            switch direction {
                case .north: return .pi
                case .south: return 0
                case .east:  return .pi / 2
                case .west:  return -.pi / 2
            }
        }

        let targetAngle = angle(for: newDirection)
        
        let rotation = simd_quatf(angle: targetAngle, axis: SIMD3<Float>(0, 1, 0))
        carEntity.transform.rotation = rotation
        carPosition.carDirection = newDirection

        var newRow = carPosition.row
        var newCol = carPosition.col

        switch newDirection {
            case .north: newRow -= number
            case .south: newRow += number
            case .east:  newCol += number
            case .west:  newCol -= number
        }

        // Clamp within map
        newRow = max(0, min(size - 1, newRow))
        newCol = max(0, min(size - 1, newCol))

        let newTranslation = SIMD3<Float>(Float(newCol), 0.1, Float(newRow))

        carEntity.move(
            to: Transform(
                scale: carPosition.carScale,
                rotation: rotation,
                translation: newTranslation
            ),
            relativeTo: car.parent,
            duration: 0.7 * Double(number),
            timingFunction: .easeInOut
        )

        carPosition.row = newRow
        carPosition.col = newCol
    }
}
