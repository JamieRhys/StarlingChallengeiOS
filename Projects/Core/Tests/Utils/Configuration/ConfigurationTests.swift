//
//  ConfigurationTests.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 17/12/2025.
//

import XCTest
import Cuckoo
@testable import Core

final class ConfigurationTests: XCTestCase {
// MARK: Setup and Teardown
    
    var mockBundle: MockBundleTypeProtocol!
    
    override func setUp() {
        super.setUp()
        mockBundle = MockBundleTypeProtocol()
    }
    
// MARK: Tests
    
    func test_retrieveInt() throws {
        // Setup
        let expected: Int = 42
        
        stub(mockBundle) { stub in
            when(stub.object(forInfoDictionaryKey: "INT_KEY")).thenReturn(expected)
        }
        
        // When
        let actual: Int = try Configuration.value(for: "INT_KEY", in: mockBundle)
        
        // Then and Verify
        XCTAssertEqual(actual, expected, "The retrieved value should match \(expected)")
    }
    
    func test_retrieveString() throws {
        // Setup
        let expected: String = "Hello, world!"
        
        stub(mockBundle) { stub in
            when(stub.object(forInfoDictionaryKey: "STRING_KEY")).thenReturn(expected)
        }
        
        // When
        let actual: String = try Configuration.value(for: "STRING_KEY", in: mockBundle)
        
        // Then and Verify
        XCTAssertEqual(actual, expected, "The retrieved value should match \(expected)")
    }
    
    func test_retrieveBool() throws {
        // Setup
        let expected: Bool = true
        
        stub(mockBundle) { stub in
            when(stub.object(forInfoDictionaryKey: "STRING_BOOL")).thenReturn(true)
        }
        
        // When
        let actual: Bool = try Configuration.value(for: "STRING_BOOL", in: mockBundle)
        
        // Then and Verify
        XCTAssertEqual(actual, expected, "The retrieved value should match \(expected)")
    }
    
    func test_retrievingMissingKeyThrows() {
        // Setup
        stub(mockBundle) { stub in
            when(stub.object(forInfoDictionaryKey: "MISSING_KEY")).thenReturn(nil)
        }
        
        // When, Then and Verify
        XCTAssertThrowsError(try Configuration.value(for: "MISSING_KEY", in: mockBundle) as Int) { error in
            XCTAssertEqual(error as? Configuration.Error, .missingKey)
        }
    }
    
    func test_retrievingInvalidValueTypeThrows() {
        // Setup
        stub(mockBundle) { stub in
            when(stub.object(forInfoDictionaryKey: "INVALID_KEY")).thenReturn("Not a Number")
        }
        
        // When, Then and Verify
        XCTAssertThrowsError(try Configuration.value(for: "INVALID_KEY", in: mockBundle) as Int) { error in
            XCTAssertEqual(error as? Configuration.Error, .invalidValue)
        }
    }
}
