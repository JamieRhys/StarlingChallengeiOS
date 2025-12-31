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
    
    func test_performRequest_whenSuccessResponse_thenCompletionCalledWithSuccess() {
        // Setup
        let expected = AccountHolderDto(
            accountHolderUid: UUID().uuidString,
            accountHolderType: "Primary"
        )
        
        stub(mockNetworkClient) { stub in
            when(stub.request(
                url: any(),
                headers: any(),
                method: equal(to: .get),
                type: any(),
                completion: any()
            )).then { _, _, _, _, completion in
                completion(.success(expected))
            }
        }
        
        // When, Then and Verify
        sut.performRequest(
            path: "path",
            additionalHeaders: [:],
            method: .get,
            type: AccountHolderDto.self,
        ) { result in
            switch result {
                case .success(let actual):
                    XCTAssertEqual(actual, expected)
                case .failure(let error):
                    XCTFail("Expected to success. Got error: \(error)")
            }
        }
    }
    
    func test_performRequest_whenFailureResponse_thenErrorReturned() {
        // Setup
        let expected = ApiErrors.unauthorised
        stub(mockNetworkClient) { stub in
            when(stub.request(
                url: any(),
                headers: any(),
                method: any(),
                type: any(AccountHolderDto.Type.self),
                completion: any())
            ).then { _, _, _, _, completion in
                completion(.failure(expected))
            }
        }
        
        // When, then and Verify
        sut.performRequest(
            path: "path",
            additionalHeaders: [:],
            method: .get,
            type: AccountHolderDto.self,
        ) { result in
            switch result {
                case .success(_):
                    XCTFail("Expected to fail. Got success instead")
                case .failure(let actual):
                    XCTAssertEqual(actual, expected)
            }
        }
    }
}
