//
//  PersistenceStoreTests.swift
//  CoreTests
//
//  Created by Jamie-Rhys Edwards on 23/12/2025.
//

import XCTest
import RealmSwift
@testable import Core

final class PersistenceStoreTests: XCTestCase {
// MARK: Setup and Teardown
    
    var sut: PersistenceStore!
    var dateFormatter: DateFormatter!
    
    override func setUp() {
        let config = Realm.Configuration(inMemoryIdentifier: "testRealm")
        sut = PersistenceStore(configuration: config)
        dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd"
    }
    
    override func tearDown() {
        sut = nil
    }
    
// MARK: Tests
    
    func test_saveAndFetch_successfullyPersistsObject() throws {
        // Setup
        let expected = RealmAccountHolder(
            uuid: UUID(),
            title: "Mr",
            firstName: "Joe",
            lastName: "Bloggs",
            dateOfBirth: dateFormatter.date(from: "1993-06-02")!,
            email: "joe.bloggs@example.com",
            phone: "07900000001",
            accountType: AccountHolderType.INDIVIDUAL.rawValue,
            accounts: List<RealmAccount>()
        )
        
        // When
        try sut.save(expected)
        let actual: RealmAccountHolder? = try sut.fetch(RealmAccountHolder.self, filter: nil).first
        
        // Then and Verify
        XCTAssertEqual(actual?.uuid, expected.uuid)
    }
    
    func test_saveBulkAndFetch_successfullyPersistsObjects() throws {
        // Setup
        let expected = [
            RealmAccountHolder(
                uuid: UUID(),
                title: "Mr",
                firstName: "Joe",
                lastName: "Bloggs",
                dateOfBirth: dateFormatter.date(from: "1993-06-02")!,
                email: "joe.bloggs@example.com",
                phone: "07900000001",
                accountType: AccountHolderType.INDIVIDUAL.rawValue,
                accounts: List<RealmAccount>()
            ),
            RealmAccountHolder(
                uuid: UUID(),
                title: "Mrs",
                firstName: "Janet",
                lastName: "Bloggs",
                dateOfBirth: dateFormatter.date(from: "1994-06-02")!,
                email: "janet.bloggs@example.com",
                phone: "07900000001",
                accountType: AccountHolderType.INDIVIDUAL.rawValue,
                accounts: List<RealmAccount>()
            ),
            RealmAccountHolder(
                uuid: UUID(),
                title: "Mr",
                firstName: "James",
                lastName: "Bloggs",
                dateOfBirth: dateFormatter.date(from: "2015-06-02")!,
                email: "james.bloggs@example.com",
                phone: "07900000001",
                accountType: AccountHolderType.INDIVIDUAL.rawValue,
                accounts: List<RealmAccount>()
            ),
        ]
        
        // When
        try sut.save(expected)
        let actual: [RealmAccountHolder?] = try sut.fetch(RealmAccountHolder.self, filter: nil)
        
        // Then and Verify
        XCTAssertEqual(actual.count, expected.count)
        XCTAssertEqual(actual.first??.uuid, expected.first?.uuid)
        XCTAssertEqual(actual[actual.count - 1]?.uuid, expected[expected.count - 1].uuid)
    }
}
