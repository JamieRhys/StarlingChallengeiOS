//
//  HomeRepositoryTests.swift
//  Home
//
//  Created by Jamie-Rhys Edwards on 29/12/2025.
//

import XCTest
import Cuckoo
import RealmSwift
import Core
@testable import Home

final class HomeRepositoryTests: XCTestCase {
    
// - MARK: Setup and Teardown
    
    private var sut: HomeRepositoryProtocol!
    private var dateFormatter: DateFormatter!
    private var mockApiService: MockStarlingBankApiServiceProtocol!
    private var mockPersistenceStore: MockPersistenceStoreProtocol!
    
    override func setUp() {
        dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd"
        
        mockApiService = MockStarlingBankApiServiceProtocol()
        mockPersistenceStore = MockPersistenceStoreProtocol()
        
        sut = HomeRepository(
            apiService: mockApiService,
            persistenceStore: mockPersistenceStore,
        )
    }
    
    override func tearDown() {
        sut = nil
        mockApiService = nil
        mockPersistenceStore = nil
    }
    
// MARK: Tests
    
    // TODO: Test Persistence Store happy path.
    
    func test_fetchAccountHolder_whenPersistenceProvidesObject_thenObjectMappedCorrectlyAndReturned() async {
        // Setup
        let expected = AccountHolder(
            uuid: UUID(),
            title: "Mr",
            firstName: "Joe",
            lastName: "Bloggs",
            dateOfBirth: dateFormatter.date(from: "1980-01-01")!,
            email: "joe.bloggs@example.com",
            phone: "07900000001",
            accountType: AccountHolderType.individual,
        )
        
        let pso = RealmAccountHolder(
            uuid: expected.uuid,
            title: expected.title,
            firstName: expected.firstName,
            lastName: expected.lastName,
            dateOfBirth: expected.dateOfBirth,
            email: expected.email,
            phone: expected.phone,
            accountType: expected.accountType.rawValue,
        )
        
        stub(mockPersistenceStore) { stub in
            when(stub.fetch(any(RealmAccountHolder.Type.self), filter: isNil())).thenReturn([pso])
        }
        
        // When, Then and Verify
        await sut.fetchAccountHolder { result in
            switch result {
                case .success(let actual):
                    XCTAssertEqual(actual, expected)
                    
                    verify(self.mockApiService, times(0)).fetchIndividual(completion: any())
                case .failure(let error):
                    XCTFail("Expected to succeed. Got error: \(error)")
            }
        }
    }
    
    func test_fetchAccountHolder_whenPersistenceStoreReturnsEmpty_thenApiQueriedAndMappedObjectReturned() async {
        // Setup
        let expected = AccountHolder(
            uuid: UUID(),
            title: "Mr",
            firstName: "Joe",
            lastName: "Bloggs",
            dateOfBirth: dateFormatter.date(from: "1980-01-01")!,
            email: "joe.bloggs@example.com",
            phone: "07900000001",
            accountType: AccountHolderType.individual,
        )
        
        let individualDto = IndividualDto(
            title: expected.title,
            firstName: expected.firstName,
            lastName: expected.lastName,
            dateOfBirth: "1980-01-01",
            email: expected.email,
            phone: expected.phone,
        )
        
        let accountHolderDto = AccountHolderDto(
            accountHolderUid: expected.uuid.uuidString,
            accountHolderType: expected.accountType.toString().uppercased()
        )
        
        stub(mockPersistenceStore!) { stub in
            when(stub.fetch(any(RealmAccountHolder.Type.self), filter: isNil() as ParameterMatcher<NSPredicate?>).thenReturn([]))
            when(stub.save(any(RealmAccountHolder.self))).thenDoNothing()
        }
        
        stub(mockApiService!) { stub in
            when(stub.fetchAccountHolder(completion: any())).then { completion in
                completion(.success(accountHolderDto))
            }
            
            when(stub.fetchIndividual(completion: any())).then { completion in
                completion(.success(individualDto))
            }
        }
        
        // When, Then and Verify
        await sut.fetchAccountHolder { result in
            switch result {
                case .success(let actual):
                    XCTAssertEqual(actual, expected)
                    
                    verify(self.mockPersistenceStore, times(1)).save(any(RealmAccountHolder.self))
                case .failure(let error):
                    XCTFail("Expected to suceed. Got error: \(error)")
            }
        }
    }
    
    func test_fetchAccountHolder_whenPersistenceStoreThrowsMismatchedThreadError_thenRepositoryErrorRethrown() async {
        // Setup
        let expected = RepositoryErrors.internalError
        
        stub(mockPersistenceStore!) { stub in
            when(stub.fetch(any(RealmAccountHolder.Type.self), filter: isNil() as ParameterMatcher<NSPredicate?>).thenThrow(PersistenceError.threadMismatch))
        }
        
        // When, Then and Verify
        await sut.fetchAccountHolder { result in
            switch result {
                case .success(_):
                    XCTFail("Expected failure. Got success.")
                case .failure(let actual):
                    XCTAssertEqual(actual, expected)
            }
        }
    }
    
    func test_fetchAccountHolder_whenPersistenceStoreThrowsParsingError_thenRepositoryErrorRethrown() async {
        // Setup
        let expected = RepositoryErrors.parsingError
        
        stub(mockPersistenceStore!) { stub in
            when(stub.fetch(any(RealmAccountHolder.Type.self), filter: isNil() as ParameterMatcher<NSPredicate?>).thenThrow(PersistenceError.migrationRequired))
        }
        
        // When, Then and Verify
        await sut.fetchAccountHolder { result in
            switch result {
                case .success(_):
                    XCTFail("Expected failure. Got success.")
                case .failure(let actual):
                    XCTAssertEqual(actual, expected)
            }
        }
    }
    
    func test_fetchAccountHolder_whenApiServiceThrowsUnauthorisedError_thenRepositoryErrorRethrown() async {
        // Setup
        let expected = RepositoryErrors.invalidAccessTokenError
        
        stub(mockPersistenceStore!) { stub in
            when(stub.fetch(any(RealmAccountHolder.Type.self), filter: isNil() as ParameterMatcher<NSPredicate?>).thenReturn([]))
        }
        
        stub(mockApiService!) { stub in
            when(stub.fetchIndividual(completion: any())).then { completion in
                completion(.failure(ApiErrors.unauthorised))
            }
        }
        
        // When, Then and Verify
        await sut.fetchAccountHolder { result in
            switch result {
                case .success(_):
                    XCTFail("Expected failure. Got success.")
                case .failure(let actual):
                    XCTAssertEqual(actual, expected)
            }
        }
    }
    
    func test_fetchAccountHolder_whenApiServiceThrowsNotFoundError_thenRepositoryErrorRethrown() async {
        // Setup
        let expected = RepositoryErrors.missingAccountInformationError
        
        stub(mockPersistenceStore!) { stub in
            when(stub.fetch(any(RealmAccountHolder.Type.self), filter: isNil() as ParameterMatcher<NSPredicate?>).thenReturn([]))
        }
        
        stub(mockApiService!) { stub in
            when(stub.fetchIndividual(completion: any())).then { completion in
                completion(.failure(ApiErrors.notFound))
            }
        }
        
        // When, Then and Verify
        await sut.fetchAccountHolder { result in
            switch result {
                case .success(_):
                    XCTFail("Expected failure. Got success.")
                case .failure(let actual):
                    XCTAssertEqual(actual, expected)
            }
        }
    }
    
    func test_fetchAccountHolder_whenApiServiceThrowsInternalServerError_thenRepositoryErrorRethrown() async {
        // Setup
        let expected = RepositoryErrors.internalError
        
        stub(mockPersistenceStore!) { stub in
            when(stub.fetch(any(RealmAccountHolder.Type.self), filter: isNil() as ParameterMatcher<NSPredicate?>).thenReturn([]))
        }
        
        stub(mockApiService!) { stub in
            when(stub.fetchIndividual(completion: any())).then { completion in
                completion(.failure(ApiErrors.internalServerError))
            }
        }
        
        // When, Then and Verify
        await sut.fetchAccountHolder { result in
            switch result {
                case .success(_):
                    XCTFail("Expected failure. Got success.")
                case .failure(let actual):
                    XCTAssertEqual(actual, expected)
            }
        }
    }
    
    func test_fetchAccountHolder_whenApiServiceThrowsUnknownStatusCodeError_thenRepositoryErrorRethrown() async {
        // Setup
        let expected = RepositoryErrors.internalError
        
        stub(mockPersistenceStore!) { stub in
            when(stub.fetch(any(RealmAccountHolder.Type.self), filter: isNil() as ParameterMatcher<NSPredicate?>).thenReturn([]))
        }
        
        stub(mockApiService!) { stub in
            when(stub.fetchIndividual(completion: any())).then { completion in
                completion(.failure(ApiErrors.unknownStatusCode(999)))
            }
        }
        
        // When, Then and Verify
        await sut.fetchAccountHolder { result in
            switch result {
                case .success(_):
                    XCTFail("Expected failure. Got success.")
                case .failure(let actual):
                    XCTAssertEqual(actual, expected)
            }
        }
    }
    
    
}
