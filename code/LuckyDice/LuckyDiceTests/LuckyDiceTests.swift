import XCTest
import RealityKit
import RealityKitContent
@testable import LuckyDice

class ModelLoadingTests: XCTestCase {
    
    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
        continueAfterFailure = false
    }
    
    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }
    
    // MARK: - Game Scene Model Tests
    
    func testLoadGameScene() async throws {
        let expectation = XCTestExpectation(description: "Game scene should load successfully")
        
        do {
            let gameScene = try await Entity(named: "Game")
            XCTAssertNotNil(gameScene, "Game scene should not be nil")
            expectation.fulfill()
        } catch {
            XCTFail("Failed to load Game scene: \(error.localizedDescription)")
            expectation.fulfill()
        }
        
        await fulfillment(of: [expectation], timeout: 10.0)
    }
    
    func testLoadCarModel() async throws {
        let expectation = XCTestExpectation(description: "Car model should load successfully")
        
        do {
            let gameScene = try await Entity(named: "Game")
            guard let carModel = await gameScene.findEntity(named: "Car") else {
                XCTFail("Car model not found in Game scene")
                expectation.fulfill()
                return
            }
            
            XCTAssertNotNil(carModel, "Car model should not be nil")
//            XCTAssertEqual(carModel.name, "Car", "Entity should be named 'Car'")
            expectation.fulfill()
        } catch {
            XCTFail("Failed to load Car model: \(error.localizedDescription)")
            expectation.fulfill()
        }
        
        await fulfillment(of: [expectation], timeout: 10.0)
    }
    
    func testLoadBlueTileModel() async throws {
        let expectation = XCTestExpectation(description: "BlueTile model should load successfully")
        
        do {
            let gameScene = try await Entity(named: "Game")
            guard let blueTileModel = await gameScene.findEntity(named: "BlueTile") else {
                XCTFail("BlueTile model not found in Game scene")
                expectation.fulfill()
                return
            }
            
            XCTAssertNotNil(blueTileModel, "BlueTile model should not be nil")
//            XCTAssertEqual(blueTileModel.name, "BlueTile", "Entity should be named 'BlueTile'")
            expectation.fulfill()
        } catch {
            XCTFail("Failed to load BlueTile model: \(error.localizedDescription)")
            expectation.fulfill()
        }
        
        await fulfillment(of: [expectation], timeout: 10.0)
    }
    
    func testLoadBlackTileModel() async throws {
        let expectation = XCTestExpectation(description: "BlackTile model should load successfully")
        
        do {
            let gameScene = try await Entity(named: "Game")
            guard let blackTileModel = await gameScene.findEntity(named: "BlackTile") else {
                XCTFail("BlackTile model not found in Game scene")
                expectation.fulfill()
                return
            }
            
            XCTAssertNotNil(blackTileModel, "BlackTile model should not be nil")
//            XCTAssertEqual(blackTileModel.name, "BlackTile", "Entity should be named 'BlackTile'")
            expectation.fulfill()
        } catch {
            XCTFail("Failed to load BlackTile model: \(error.localizedDescription)")
            expectation.fulfill()
        }
        
        await fulfillment(of: [expectation], timeout: 10.0)
    }
    
    func testLoadRedTileModel() async throws {
        let expectation = XCTestExpectation(description: "RedTile model should load successfully")
        
        do {
            let gameScene = try await Entity(named: "Game")
            guard let redTileModel = await gameScene.findEntity(named: "RedTile") else {
                XCTFail("RedTile model not found in Game scene")
                expectation.fulfill()
                return
            }
            
            XCTAssertNotNil(redTileModel, "RedTile model should not be nil")
//            XCTAssertEqual(redTileModel.name, "RedTile", "Entity should be named 'RedTile'")
            expectation.fulfill()
        } catch {
            XCTFail("Failed to load RedTile model: \(error.localizedDescription)")
            expectation.fulfill()
        }
        
        await fulfillment(of: [expectation], timeout: 10.0)
    }
    
    func testLoadCompassModel() async throws {
        let expectation = XCTestExpectation(description: "Compass model should load successfully")
        
        do {
            let gameScene = try await Entity(named: "Game")
            guard let compassModel = await gameScene.findEntity(named: "Compass") else {
                XCTFail("Compass model not found in Game scene")
                expectation.fulfill()
                return
            }
            
            XCTAssertNotNil(compassModel, "Compass model should not be nil")
//            XCTAssertEqual(compassModel.name, "Compass", "Entity should be named 'Compass'")
            expectation.fulfill()
        } catch {
            XCTFail("Failed to load Compass model: \(error.localizedDescription)")
            expectation.fulfill()
        }
        
        await fulfillment(of: [expectation], timeout: 10.0)
    }
    
    // MARK: - Dice Model Tests
    
    func testLoadDiceModel() async throws {
        let expectation = XCTestExpectation(description: "Dice model should load successfully")
        
        do {
            let diceModel = try await Entity(named: "dice")
            XCTAssertNotNil(diceModel, "Dice model should not be nil")
            expectation.fulfill()
        } catch {
            XCTFail("Failed to load dice model: \(error.localizedDescription)")
            expectation.fulfill()
        }
        
        await fulfillment(of: [expectation], timeout: 10.0)
    }
    
    func testDiceModelHierarchy() async throws {
        let expectation = XCTestExpectation(description: "Dice model should have proper hierarchy")
        
        do {
            let diceModel = try await Entity(named: "dice")
            
//            XCTAssertFalse(diceModel.children.isEmpty, "Dice model should have children")
            
            guard let firstChild = await diceModel.children.first else {
                XCTFail("First child should exist")
                expectation.fulfill()
                return
            }
            
            XCTAssertNotNil(firstChild, "First child should exist")
            
            if await !firstChild.children.isEmpty {
                let actualDice = await firstChild.children.first
                XCTAssertNotNil(actualDice, "Actual dice entity should exist in hierarchy")
            }
            
            expectation.fulfill()
        } catch {
            XCTFail("Failed to test dice model hierarchy: \(error.localizedDescription)")
            expectation.fulfill()
        }
        
        await fulfillment(of: [expectation], timeout: 10.0)
    }
    
    // MARK: - Environment Resource Tests
    
    func testLoadStudioEnvironment() async throws {
        let expectation = XCTestExpectation(description: "Studio environment should load successfully")
        
        do {
            let environment = try await EnvironmentResource(named: "studio")
            XCTAssertNotNil(environment, "Studio environment should not be nil")
            expectation.fulfill()
        } catch {
            XCTFail("Failed to load studio environment: \(error.localizedDescription)")
            expectation.fulfill()
        }
        
        await fulfillment(of: [expectation], timeout: 10.0)
    }
    
    // MARK: - Combined Loading Tests
    
    func testLoadAllRequiredModels() async throws {
        let expectation = XCTestExpectation(description: "All required models should load successfully")
        
        do {
            // Load Game scene and all its components
            let gameScene = try await Entity(named: "Game")
            let carModel = await gameScene.findEntity(named: "Car")
            let blueTileModel = await gameScene.findEntity(named: "BlueTile")
            let blackTileModel = await gameScene.findEntity(named: "BlackTile")
            let redTileModel = await gameScene.findEntity(named: "RedTile")
            let compassModel = await gameScene.findEntity(named: "Compass")
            
            // Load dice model
            let diceModel = try await Entity(named: "dice")
            
            // Load environment
            let environment = try await EnvironmentResource(named: "studio")
            
            // Assert all models loaded successfully
            XCTAssertNotNil(gameScene, "Game scene should load")
            XCTAssertNotNil(carModel, "Car model should load")
            XCTAssertNotNil(blueTileModel, "BlueTile model should load")
            XCTAssertNotNil(blackTileModel, "BlackTile model should load")
            XCTAssertNotNil(redTileModel, "RedTile model should load")
            XCTAssertNotNil(compassModel, "Compass model should load")
            XCTAssertNotNil(diceModel, "Dice model should load")
            XCTAssertNotNil(environment, "Studio environment should load")
            
            expectation.fulfill()
        } catch {
            XCTFail("Failed to load all required models: \(error.localizedDescription)")
            expectation.fulfill()
        }
        
        await fulfillment(of: [expectation], timeout: 15.0)
    }
    
    // MARK: - Performance Tests
    
    func testModelLoadingPerformance() {
        measure {
            let expectation = XCTestExpectation(description: "Model loading performance test")
            
            Task {
                do {
                    let gameScene = try await Entity(named: "Game")
                    let _ = await gameScene.findEntity(named: "Car")
                    let _ = await gameScene.findEntity(named: "BlueTile")
                    let _ = await gameScene.findEntity(named: "BlackTile")
                    let _ = await gameScene.findEntity(named: "RedTile")
                    let _ = await gameScene.findEntity(named: "Compass")
                    let _ = try await Entity(named: "dice")
                    let _ = try await EnvironmentResource(named: "studio")
                    
                    expectation.fulfill()
                } catch {
                    XCTFail("Performance test failed: \(error.localizedDescription)")
                }
            }
            
            wait(for: [expectation], timeout: 10.0)
        }
    }
    
    // MARK: - Error Handling Tests
    
    func testLoadingNonExistentModel() async throws {
        let expectation = XCTestExpectation(description: "Loading non-existent model should throw error")
        
        do {
            let _ = try await Entity(named: "NonExistentModel")
            XCTFail("Loading non-existent model should throw an error")
        } catch {
            // Expected behavior - loading a non-existent model should throw an error
            XCTAssertTrue(true, "Correctly threw error for non-existent model: \(error.localizedDescription)")
            expectation.fulfill()
        }
        
        await fulfillment(of: [expectation], timeout: 5.0)
    }
    
    func testFindingNonExistentEntityInGameScene() async throws {
        let expectation = XCTestExpectation(description: "Finding non-existent entity should return nil")
        
        do {
            let gameScene = try await Entity(named: "Game")
            let nonExistentEntity = await gameScene.findEntity(named: "NonExistentEntity")
            
            XCTAssertNil(nonExistentEntity, "Non-existent entity should return nil")
            expectation.fulfill()
        } catch {
            XCTFail("Failed to test non-existent entity search: \(error.localizedDescription)")
            expectation.fulfill()
        }
        
        await fulfillment(of: [expectation], timeout: 5.0)
    }
    
    // MARK: - Model Properties Tests
    
    func testDiceModelCanBeCloned() async throws {
        let expectation = XCTestExpectation(description: "Dice model should be clonable")
        
        do {
            let diceModel = try await Entity(named: "dice")
            
            guard let firstChild = await diceModel.children.first,
                  let actualDice = await firstChild.children.first else {
                XCTFail("Dice model hierarchy not found")
                expectation.fulfill()
                return
            }
            
            let clonedDice = await actualDice.clone(recursive: true)
            XCTAssertNotNil(clonedDice, "Dice should be clonable")
            XCTAssertTrue(actualDice !== clonedDice, "Cloned dice should be a different instance")
            
            expectation.fulfill()
        } catch {
            XCTFail("Failed to test dice cloning: \(error.localizedDescription)")
            expectation.fulfill()
        }
        
        await fulfillment(of: [expectation], timeout: 10.0)
    }
    
    func testCompassModelCanBeCloned() async throws {
        let expectation = XCTestExpectation(description: "Compass model should be clonable")
        
        do {
            let gameScene = try await Entity(named: "Game")
            
            guard let compassModel = await gameScene.findEntity(named: "Compass") else {
                XCTFail("Compass model not found in Game scene")
                expectation.fulfill()
                return
            }
            
            let clonedCompass = await compassModel.clone(recursive: true)
            XCTAssertNotNil(clonedCompass, "Compass should be clonable")
            XCTAssertTrue(compassModel !== clonedCompass, "Cloned compass should be a different instance")
//            XCTAssertEqual(compassModel.name, clonedCompass.name, "Cloned compass should have the same name")
            
            expectation.fulfill()
        } catch {
            XCTFail("Failed to test compass cloning: \(error.localizedDescription)")
            expectation.fulfill()
        }
        
        await fulfillment(of: [expectation], timeout: 10.0)
    }
}
