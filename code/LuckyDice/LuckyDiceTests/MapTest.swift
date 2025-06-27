////
////  MapTest.swift
////  LuckyDiceTests
////
////  Created by Pawara Navojith on 27/06/2025.
////
//
//import XCTest
//import RealityKit
//@testable import LuckyDice
//import RealityKitContent
//
//final class GameMapTests: XCTestCase {
//    var content: RealityViewContentMock!
//    var redTile: Entity!
//    var blueTile: Entity!
//    var blackTile: Entity!
//    var car: Entity!
//    var gameMap: GameMap!
//
//    override func setUp() {
//        super.setUp()
//        content = RealityViewContentMock()
//        redTile = Entity()
//        blueTile = Entity()
//        blackTile = Entity()
//        car = Entity()
//        gameMap = GameMap(
//            content: content,
//            size: 5,
//            redTile: redTile,
//            blueTile: blueTile,
//            blackTile: blackTile,
//            car: car
//        )
//    }
//
//    override func tearDown() {
//        content = nil
//        redTile = nil
//        blueTile = nil
//        blackTile = nil
//        car = nil
//        gameMap = nil
//        super.tearDown()
//    }
//
//    func testGenerateMap_createsMapWithCorrectSize() {
//        let map = gameMap.generateMap(size: 5)
//        XCTAssertEqual(map.count, 5, "Map should have 5 rows")
//        XCTAssertEqual(map[0].count, 5, "Each map row should have 5 columns")
//    }
//
//    func testGenerateMap_spawnCellIsAtOrigin() {
//        let map = gameMap.generateMap(size: 5)
//        let spawnCell = map[0][0]
//        XCTAssertEqual(spawnCell.type, .spawn, "Cell at (0,0) should be spawn cell")
//    }
//
//    func testGenerateMap_entitiesAddedToContent() {
//        let _ = gameMap.generateMap(size: 5)
//        XCTAssertGreaterThan(content.addedEntities.count, 0, "Entities should be added to content")
//    }
//
//    func testCarClone_hasCorrectInitialScaleAndPosition() {
//        _ = gameMap.generateMap(size: 5)
//        guard let carEntity = gameMap.carEntity else {
//            XCTFail("Car entity should be created and added")
//            return
//        }
//        XCTAssertEqual(carEntity.scale, gameMap.carPosition.carScale, "Car scale should match predefined scale")
//        XCTAssertEqual(carEntity.position, SIMD3<Float>(0, 0.1, 0), "Car initial position should be at spawn cell")
//    }
//}
//
//// MARK: - Mocks
//
//class RealityViewContentMock: RealityViewContent {
//    var addedEntities: [Entity] = []
//
//    func add(_ entity: Entity) {
//        addedEntities.append(entity)
//    }
//    
//    func remove(_ entity: Entity) {
//        if let index = addedEntities.firstIndex(of: entity) {
//            addedEntities.remove(at: index)
//        }
//    }
//}
