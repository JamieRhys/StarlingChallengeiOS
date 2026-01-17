//
//  StarlingBankApiServiceTests.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 19/12/2025.
//

import XCTest
import Alamofire
import Cuckoo
@testable import Core

final class StarlingBankApiServiceTests: XCTestCase {
// MARK: Setup and Teardown
    
    private struct TestDto: Codable {
        let id: String
    }
    
    var sut: StarlingBankApiService!
    var mockNetworkClient: MockNetworkClientProtocol!
    
    override func setUp() {
        super.setUp()
        
        mockNetworkClient = MockNetworkClientProtocol()
        sut = StarlingBankApiService(networkClient: mockNetworkClient)
    }
    
    override func tearDown() {
        super.tearDown()
        
        sut = nil
        mockNetworkClient = nil
    }
    
// MARK: - Tests
    
    // Perform Request
    
    func test_givenValidParams_whenPerformingRequest_thenResponseIsSuccessful() async throws {
        // Setup
        let expected = TestDto(id: "123")
        
        stub(mockNetworkClient) { stub in
            when(
                stub.request(url: any(), headers: any(), method: equal(to: .get), parameters: nil as String?, encoder: any(), type: any())
            ).thenReturn(expected)
        }
        
        // When
        let actual = try await sut.performRequest(
            path: "path",
            additionalHeaders: [:],
            method: .get,
            parameters: nil as String?,
            encoder: URLEncodedFormParameterEncoder.default,
            type: TestDto.self
        )
        
        // Then and verify
        XCTAssertEqual(actual.id, expected.id)
    }
  
    func test_givenFailureResponse_whenPerformingRequest_thenApiErrorIsReturned() async throws {
        // Setup
        let expected = ApiErrors.unauthorised
        
        stub(mockNetworkClient) { stub in
            when(
                stub.request(
                    url: any(),
                    headers: any(),
                    method: any(),
                    parameters: nil as String?,
                    encoder: any(),
                    type: any(TestDto.Type.self),
                )
            ).thenThrow(expected)
        }
        
        // When, then and verify
        do {
            let _ = try await sut.performRequest(
                path: "path",
                additionalHeaders: [:],
                method: .get,
                parameters: nil as String?,
                encoder: URLEncodedFormParameterEncoder.default,
                type: TestDto.self,
            )
            XCTFail("Expected to fail, succeeded instead")
        } catch let actual as ApiErrors {
            XCTAssertEqual(actual, expected)
        }
    }
}
