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
    
    // Fetch Account Holder
    
    func test_fetchAccountHolder_whenSuccessResponse_thenAccountHolderDtoReturned() {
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
        sut.fetchAccountHolder { result in
            switch result {
                case .success(let actual):
                    XCTAssertEqual(actual, expected)
                case .failure(let error):
                    XCTFail("Expected to success. Got error: \(error)")
            }
        }
    }
    
    func test_fetchAccountHolder_whenFailureResponse_thenErrorReturned() {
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
        sut.fetchAccountHolder { result in
            switch result {
                case .success(_):
                    XCTFail("Expected to fail. Got success instead")
                case .failure(let actual):
                    XCTAssertEqual(actual, expected)
            }
        }
    }
    
    // Fetch Individual
    
    func test_fetchIndividual_whenSuccessResponse_thenIndividualDtoReturned() {
        // Setup
        let expected = IndividualDto(
            title: "Mr",
            firstName: "Joe",
            lastName: "Bloggs",
            dateOfBirth: "1989-02-06",
            email: "joe.bloggs@jaffakree.co.uk",
            phone: "07900000001"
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
        sut.fetchIndividual { result in
            switch result {
                case .success(let actual):
                    XCTAssertEqual(actual, expected)
                case .failure(let error):
                    XCTFail("Expected to succeed. Got error: \(error)")
            }
        }
    }
    
    func test_fetchIndividual_whenFailureResponse_thenErrorReturned() {
        // Setup
        let expected = ApiErrors.unauthorised
        
        stub(mockNetworkClient) { stub in
            when(stub.request(
                url: any(),
                headers: any(),
                method: any(),
                type: any(IndividualDto.Type.self),
                completion: any())
            ).then { _, _, _, _, completion in
                completion(.failure(expected))
            }
        }
        
        // When, Then and Verify
        sut.fetchIndividual { result in
            switch result {
                case .success(_):
                    XCTFail("Expected to fail. Got success instead")
                case .failure(let actual):
                    XCTAssertEqual(actual, expected)
            }
        }
    }
    
    // Fetch Accounts
    
    func test_fetchAccounts_whenSuccessResponse_thenIndividualDtoReturned() {
        // Setup
        let expected = AccountsResponseDto(accounts: [
            AccountDto(
                accountUid: UUID().uuidString,
                accountType: "PRIMARY",
                defaultCategory: UUID().uuidString,
                currency: "GBP",
                createdAt: "iso-date",
                name: "Personal"
            )
        ])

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
        sut.fetchAccounts { result in
            switch result {
                case .success(let actual):
                    XCTAssertEqual(actual, expected)
                case .failure(let error):
                    XCTFail("Expected to succeed. Got error: \(error)")
            }
        }
    }
    
    func test_fetchAccounts_whenFailureResponse_thenErrorReturned() {
        // Setup
        let expected = ApiErrors.unauthorised
        
        stub(mockNetworkClient) { stub in
            when(stub.request(
                url: any(),
                headers: any(),
                method: any(),
                type: any(AccountsResponseDto.Type.self),
                completion: any())
            ).then { _, _, _, _, completion in
                completion(.failure(expected))
            }
        }
        
        // When, Then and Verify
        sut.fetchAccounts { result in
            switch result {
                case .success(_):
                    XCTFail("Expected to fail. Got success instead")
                case .failure(let actual):
                    XCTAssertEqual(actual, expected)
            }
        }
    }
}
