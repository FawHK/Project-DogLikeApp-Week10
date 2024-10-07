//
//  DogLikeTests.swift
//  DogLikeTests
//
//  Created by Fawwaz Hajj Khalid on 07.10.24.
//

import XCTest
@testable import DogLike

@MainActor
final class DogLikeTests: XCTestCase {
    
    
    func testAppGreeting() throws {
        // Arrange
        let dogViewModel = DogViewModel()
        
        // Act
        let name = "Fawwaz"
        
        // Assert
        XCTAssertEqual(dogViewModel.greeting(name: name), "Welcome to DogLike, \(name)!")
        
    }
    
    func testExtractBreedNameFromValidURL() throws {
        // Arrange
        let dogViewModel = DogViewModel()
        
        // Act
        let url = "https://images.dog.ceo/breeds/chihuahua/n0210096_16x16.jpg"
        
        // Assert
        XCTAssertNotNil(dogViewModel.extractBreedName(from: url))
    }
    
    func testExtractBreedNameFromInvalidURL() throws {
        // Arrange
        let dogViewModel = DogViewModel()
        
        // Act
        let url = "https://images.pexels.com/photos/2071882/pexels-photo-2071882.jpeg?auto=compress&cs=tinysrgb&dpr=1&w=500"
        
        // Assert
        XCTAssertNil(dogViewModel.extractBreedName(from: url))
    }
    
    func testDogLikeAction() throws {
        // Arrange
        let dogViewModel = DogViewModel()
        
        // Act
        dogViewModel.likeAction()
        
        // Assert
        XCTAssertEqual(dogViewModel.likeCount, 1)
    }
    
    func testDogDislikeAction() throws {
        // Arrange
        let dogViewModel = DogViewModel()
        
        // Act
        dogViewModel.dislikeAction()
        
        // Assert
        XCTAssertEqual(dogViewModel.dislikeCount, 1)
    }
    
}
