//
//  AccountMapperTests.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 02/01/2026.
//

import XCTest
import RealmSwift
@testable import Core

final class AccountMapperTests: XCTestCase {
// MARK: - Setup and Teardown
    
    private var dateFormatter: ISO8601DateFormatter!
    private var date: Date!
    
    override func setUp() {
        date = Date()
        dateFormatter = ISO8601DateFormatter()
        dateFormatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
    }
    
// MARK: - Tests
    
    // DTO to Domain
    
        // Single Object
    
    func test_DTOtoDomain_givenValidParams_whenSuccessfullyMapping_thenReturnsExpectedDomainObject() throws {
        // Setup
        let accountDto = AccountDto(
            accountUid: UUID().uuidString,
            accountType: AccountType.PRIMARY.toString(),
            defaultCategory: UUID().uuidString,
            currency: CurrencyType.GBP.toString(),
            createdAt: "2025-08-17T21:00:11.853Z",
            name: "Personal"
        )
        
        let feedResponseDto = FeedResponseDto(feedItems: [
            FeedItemDto(
                feedItemUid: UUID().uuidString,
                categoryUid: UUID().uuidString,
                amount: CurrencyAndAmountDto(
                    currency: CurrencyType.GBP.toString(),
                    minorUnits: 400
                ),
                sourceAmount: CurrencyAndAmountDto(
                    currency: CurrencyType.GBP.toString(),
                    minorUnits: 400
                ),
                direction: DirectionType.OUT.toString(),
                updatedAt: "2025-08-17T21:00:11.853Z",
                transactionTime: "2025-08-17T21:00:11.853Z",
                settlementTime: "2025-08-17T21:00:11.853Z",
                retryAllocationUntilTime: "2025-08-17T21:00:11.853Z",
                source: SourceType.MASTER_CARD.toString(),
                sourceSubType: SourceSubType.ANDROID_PAY.toString(),
                status: StatusType.DECLINED.toString(),
                transactingApplicationUserUid: UUID().uuidString,
                counterPartyType: CounterPartyType.CUSTOMER.toString(),
                counterPartyName: "Sainsbury's Croydon",
                counterPartySubEntityUid: UUID().uuidString,
                counterPartySubEntityName: "",
                counterPartySubEntityIdentifier: "",
                counterPartySubEntitySubIdentifier: "",
                exchangeRate: 4041,
                totalFees: 4041,
                totalFeeAmount: nil,
                reference: "Testing, testing, 123",
                country: CountryType.GB.toString(),
                spendingCategory: SpendingCategoryType.ADMIN.toString(),
                userNote: "Add to Receipts",
                roundUp: nil,
                hasAttachment: false,
                hasReceipt: false,
                batchPaymentDetails: nil
            ),
            FeedItemDto(
                feedItemUid: UUID().uuidString,
                categoryUid: UUID().uuidString,
                amount: CurrencyAndAmountDto(
                    currency: CurrencyType.GBP.toString(),
                    minorUnits: 400
                ),
                sourceAmount: CurrencyAndAmountDto(
                    currency: CurrencyType.GBP.toString(),
                    minorUnits: 400
                ),
                direction: DirectionType.OUT.toString(),
                updatedAt: "2025-08-17T21:00:11.853Z",
                transactionTime: "2025-08-17T21:00:11.853Z",
                settlementTime: "2025-08-17T21:00:11.853Z",
                retryAllocationUntilTime: "2025-08-17T21:00:11.853Z",
                source: SourceType.MASTER_CARD.toString(),
                sourceSubType: SourceSubType.ANDROID_PAY.toString(),
                status: StatusType.DECLINED.toString(),
                transactingApplicationUserUid: UUID().uuidString,
                counterPartyType: CounterPartyType.CUSTOMER.toString(),
                counterPartyName: "Sainsbury's Croydon",
                counterPartySubEntityUid: UUID().uuidString,
                counterPartySubEntityName: "",
                counterPartySubEntityIdentifier: "",
                counterPartySubEntitySubIdentifier: "",
                exchangeRate: 4041,
                totalFees: 4041,
                totalFeeAmount: nil,
                reference: "Testing, testing, 123",
                country: CountryType.GB.toString(),
                spendingCategory: SpendingCategoryType.ADMIN.toString(),
                userNote: "Add to Receipts",
                roundUp: nil,
                hasAttachment: false,
                hasReceipt: false,
                batchPaymentDetails: nil
            ),
        ])
        
        let expectedFeed = try feedResponseDto.feedItems.map { item in
            return try FeedItemMapper.toDomain(from: item)
        }
        
        let expected = Account(
            accountUid: UUID(uuidString: accountDto.accountUid)!,
            accountType: AccountType.PRIMARY,
            defaultCategory: UUID(uuidString: accountDto.defaultCategory)!,
            currency: CurrencyType.GBP,
            createdAt: dateFormatter.date(from: accountDto.createdAt)!,
            name: accountDto.name,
            feed: expectedFeed,
        )
        
        // When
        let actual: Account = try AccountMapper.toDomain(
            accountDto: accountDto,
            feedResponseDto: feedResponseDto,
        )
        
        // Then and Verify
        XCTAssertEqual(actual.accountUid, expected.accountUid)
        XCTAssertEqual(actual.accountType, expected.accountType)
        XCTAssertEqual(actual.defaultCategory, expected.defaultCategory)
        XCTAssertEqual(actual.currency, expected.currency)
        XCTAssertEqual(actual.createdAt, expected.createdAt)
        XCTAssertEqual(actual.name, expected.name)
    }
    
//    func test_DTOtoDomain_givenMalformedAccountUIDField_whenMappingToDomain_thenInvalidUUIDFormatMappingErrorThrown() throws {
//        // Setup
//        let accountDto = AccountDto(
//            accountUid: "non-valid-uuid-string",
//            accountType: AccountType.PRIMARY.toString(),
//            defaultCategory: UUID().uuidString,
//            currency: CurrencyType.GBP.toString(),
//            createdAt: dateFormatter.string(from: date),
//            name: "Personal"
//        )
//        
//        let expected = MappingErrors.invalidUUIDFormat
//        
//        // When, Then and Verify
//        XCTAssertThrowsError(try AccountMapper.toDomain(from: accountDto)) { actual in
//            XCTAssertEqual(actual as? MappingErrors, expected)
//        }
//    }
//    
//            // TODO: Test malformed accountType AccountType string throws MappingError.invalidEnumType
//    func test_DTOtoDomain_givenMalformedAccountTypeField_whenMappingToDomain_thenInvalidEnumTypeMappingErrorThrown() throws {
//        // Setup
//        let accountDto = AccountDto(
//            accountUid: UUID().uuidString,
//            accountType: "PRMARY",
//            defaultCategory: UUID().uuidString,
//            currency: CurrencyType.GBP.toString(),
//            createdAt: dateFormatter.string(from: date),
//            name: "Personal"
//        )
//        
//        let expected = MappingErrors.invalidEnumType
//        
//        // When, Then and Verify
//        XCTAssertThrowsError(try AccountMapper.toDomain(from: accountDto)) { actual in
//            XCTAssertEqual(actual as? MappingErrors, expected)
//        }
//        
//    }
//    
//    func test_DTOtoDomain_givenMalformedDefaultCategoryField_whenMappingToDomain_thenInvalidUUIDFormatMappingErrorThrown() throws {
//        // Setup
//        let accountDto = AccountDto(
//            accountUid: UUID().uuidString,
//            accountType: AccountType.PRIMARY.toString(),
//            defaultCategory: "non-valid-uuid-string",
//            currency: CurrencyType.GBP.toString(),
//            createdAt: dateFormatter.string(from: date),
//            name: "Personal"
//        )
//        
//        let expected = MappingErrors.invalidUUIDFormat
//        
//        // When, Then and Verify
//        XCTAssertThrowsError(try AccountMapper.toDomain(from: accountDto)) { actual in
//            XCTAssertEqual(actual as? MappingErrors, expected)
//        }
//    }
//    
//    func test_DTOtoDomain_givenMalformedCurrencyTypeField_whenMappingToDomain_thenInvalidEnumTypeMappingErrorThrown() throws {
//        // Setup
//        let accountDto = AccountDto(
//            accountUid: UUID().uuidString,
//            accountType: AccountType.PRIMARY.toString(),
//            defaultCategory: UUID().uuidString,
//            currency: "GBO",
//            createdAt: dateFormatter.string(from: date),
//            name: "Personal"
//        )
//        
//        let expected = MappingErrors.invalidEnumType
//        
//        // When, Then and Verify
//        XCTAssertThrowsError(try AccountMapper.toDomain(from: accountDto)) { actual in
//            XCTAssertEqual(actual as? MappingErrors, expected)
//        }
//        
//    }
//    
//    func test_DTOtoDomain_givenMalformedCreatedAtField_whenMappingToDomain_thenInvalidDateFormatMappingErrorThrown() throws {
//        // Setup
//        let accountDto = AccountDto(
//            accountUid: UUID().uuidString,
//            accountType: AccountType.PRIMARY.toString(),
//            defaultCategory: UUID().uuidString,
//            currency: CurrencyType.GBP.toString(),
//            createdAt: "1902/21/41",
//            name: "Personal"
//        )
//        
//        let expected = MappingErrors.invalidDateFormat
//        
//        // When, Then and Verify
//        XCTAssertThrowsError(try AccountMapper.toDomain(from: accountDto)) { actual in
//            XCTAssertEqual(actual as? MappingErrors, expected)
//        }
//        
//    }
//    
//        // Batch Objects
//    
//    func test_DTOtoDomainArray_givenValidParams_whenMappingToDomain_thenExpectedDomainObjectsArrayReturned() throws {
//        // Setup
//        let accountDtos: [AccountDto] = [
//            AccountDto(
//                accountUid: UUID().uuidString,
//                accountType: AccountType.PRIMARY.toString(),
//                defaultCategory: UUID().uuidString,
//                currency: CurrencyType.GBP.toString(),
//                createdAt: "2025-08-17T21:00:11.853Z",
//                name: "Personal",
//            ),
//            AccountDto(
//                accountUid: UUID().uuidString,
//                accountType: AccountType.ADDITIONAL.toString(),
//                defaultCategory: UUID().uuidString,
//                currency: CurrencyType.EUR.toString(),
//                createdAt: "2025-08-17T21:00:11.853Z",
//                name: "Euro",
//            )
//        ]
//        
//        var expected: [Account] = []
//        
//        for account in accountDtos {
//            expected.append(
//                Account(
//                    accountUid: UUID(uuidString: account.accountUid)!,
//                    accountType: AccountType.from(string: account.accountType)!,
//                    defaultCategory: UUID(uuidString: account.defaultCategory)!,
//                    currency: CurrencyType.from(string: account.currency)!,
//                    createdAt: dateFormatter.date(from: account.createdAt)!,
//                    name: account.name,
//                )
//            )
//        }
//        
//        // When
//        let actual = try AccountMapper.toDomain(from: accountDtos)
//        
//        for i in 0..<(actual.count - 1) {
//            // Then and Verify
//            XCTAssertEqual(actual[i].accountUid, expected[i].accountUid)
//            XCTAssertEqual(actual[i].accountType, expected[i].accountType)
//            XCTAssertEqual(actual[i].defaultCategory, expected[i].defaultCategory)
//            XCTAssertEqual(actual[i].currency, expected[i].currency)
//            XCTAssertEqual(actual[i].createdAt, expected[i].createdAt)
//            XCTAssertEqual(actual[i].name, expected[i].name)
//        }
//    }
//    
//    func test_DTOtoDomainArray_givenMalformedUUIDInArrayEntry_whenMappingToDomain_thenExpectedDomainObjectsArrayReturned() throws {
//        // Setup
//        let accountDtos: [AccountDto] = [
//            AccountDto(
//                accountUid: "not-a-valid-uuid",
//                accountType: AccountType.PRIMARY.toString(),
//                defaultCategory: UUID().uuidString,
//                currency: CurrencyType.GBP.toString(),
//                createdAt: dateFormatter.string(from: date),
//                name: "Personal",
//            ),
//            AccountDto(
//                accountUid: UUID().uuidString,
//                accountType: AccountType.ADDITIONAL.toString(),
//                defaultCategory: UUID().uuidString,
//                currency: CurrencyType.EUR.toString(),
//                createdAt: dateFormatter.string(from: date),
//                name: "Euro",
//            )
//        ]
//        
//        let expected = MappingErrors.invalidUUIDFormat
//        
//        // When, Then and Verify
//        XCTAssertThrowsError(try AccountMapper.toDomain(from: accountDtos)) { actual in
//            XCTAssertEqual(actual as? MappingErrors, expected)
//        }
//    }
//    
//    // Persistence Store Object to Domain Object
//    
//        // Single Object
//    
//    func test_PersistenceStoreToDomain_givenValidParams_whenSuccessfullyMapping_thenReturnsExpectedDomainObject() throws {
//        // Setup
//        let pso = RealmAccount(
//            uuid: UUID(),
//            accountType: AccountType.PRIMARY.rawValue,
//            defaultCategory: UUID(),
//            currencyType: CurrencyType.GBP.rawValue,
//            createdAt: date,
//            name: "Personal",
//            currentlySelected: true
//        )
//        
//        let expected = Account(
//            accountUid: pso.uuid,
//            accountType: AccountType.PRIMARY,
//            defaultCategory: pso.defaultCategory,
//            currency: CurrencyType.GBP,
//            createdAt: pso.createdAt,
//            name: pso.name,
//            currentlySelected: pso.currentlySelected
//        )
//        
//        // When
//        let actual = try AccountMapper.toDomain(from: pso)
//        
//        XCTAssertEqual(actual.accountUid, expected.accountUid)
//        XCTAssertEqual(actual.accountType, expected.accountType)
//        XCTAssertEqual(actual.defaultCategory, expected.defaultCategory)
//        XCTAssertEqual(actual.currency, expected.currency)
//        XCTAssertEqual(actual.createdAt, expected.createdAt)
//        XCTAssertEqual(actual.name, expected.name)
//        XCTAssertEqual(actual.currentlySelected, expected.currentlySelected)
//    }
//    
//    func test_PersistenceStoreToDomain_givenMalformedAccountType_whenMapping_thenInvalidEnumTypeMappingErrorThrown() throws {
//        // Setup
//        let pso = RealmAccount(
//            uuid: UUID(),
//            accountType: -1,
//            defaultCategory: UUID(),
//            currencyType: CurrencyType.GBP.rawValue,
//            createdAt: date,
//            name: "Personal",
//            currentlySelected: true
//        )
//        
//        let expected = MappingErrors.invalidEnumType
//        
//        // When
//        XCTAssertThrowsError(try AccountMapper.toDomain(from: pso)) { actual in
//            XCTAssertEqual(actual as? MappingErrors, expected)
//        }
//    }
//    
//    func test_PersistenceStoreToDomain_givenMalformedCurrencyType_whenMapping_thenInvalidEnumTypeMappingErrorThrown() throws {
//        // Setup
//        let pso = RealmAccount(
//            uuid: UUID(),
//            accountType: AccountType.PRIMARY.rawValue,
//            defaultCategory: UUID(),
//            currencyType: -1,
//            createdAt: date,
//            name: "Personal",
//            currentlySelected: true
//        )
//        
//        let expected = MappingErrors.invalidEnumType
//        
//        // When
//        XCTAssertThrowsError(try AccountMapper.toDomain(from: pso)) { actual in
//            XCTAssertEqual(actual as? MappingErrors, expected)
//        }
//    }
//    
//        // Batch Objects
//    
//    func test_PersistenceStoreToDomainArray_givenValidParams_whenMappingToDomain_thenExpectedDomainObjectsArrayReturned() throws {
//        // Setup
//        let psos: List<RealmAccount> = List<RealmAccount>()
//        psos.append(
//            RealmAccount(
//                uuid: UUID(),
//                accountType: AccountType.PRIMARY.rawValue,
//                defaultCategory: UUID(),
//                currencyType: CurrencyType.GBP.rawValue,
//                createdAt: date,
//                name: "Personal",
//                currentlySelected: false,
//            )
//        )
//        psos.append(
//            RealmAccount(
//                uuid: UUID(),
//                accountType: AccountType.ADDITIONAL.rawValue,
//                defaultCategory: UUID(),
//                currencyType: CurrencyType.EUR.rawValue,
//                createdAt: date,
//                name: "Euro",
//                currentlySelected: false,
//            )
//        )
//        
//        var expected: [Account] = []
//        
//        for account in psos {
//            expected.append(
//                Account(
//                    accountUid: account.uuid,
//                    accountType: AccountType(rawValue: account.accountType)!,
//                    defaultCategory: account.defaultCategory,
//                    currency: CurrencyType(rawValue: account.currencyType)!,
//                    createdAt: account.createdAt,
//                    name: account.name,
//                    currentlySelected: account.currentlySelected,
//                )
//            )
//        }
//        
//        // When
//        let actual = try AccountMapper.toDomain(from: psos)
//        
//        for i in 0..<(actual.count - 1) {
//            // Then and Verify
//            XCTAssertEqual(actual[i].accountUid, expected[i].accountUid)
//            XCTAssertEqual(actual[i].accountType, expected[i].accountType)
//            XCTAssertEqual(actual[i].defaultCategory, expected[i].defaultCategory)
//            XCTAssertEqual(actual[i].currency, expected[i].currency)
//            XCTAssertEqual(actual[i].createdAt, expected[i].createdAt)
//            XCTAssertEqual(actual[i].name, expected[i].name)
//        }
//    }
//    
//    func test_PersistenceStoretoDomainArray_givenMalformedEnumTypeInArrayEntry_whenMappingToDomain_thenExpectedDomainObjectsArrayReturned() throws {
//        // Setup
//        let psos: List<RealmAccount> = List<RealmAccount>()
//        psos.append(
//            RealmAccount(
//                uuid: UUID(),
//                accountType: AccountType.PRIMARY.rawValue,
//                defaultCategory: UUID(),
//                currencyType: CurrencyType.GBP.rawValue,
//                createdAt: date,
//                name: "Personal",
//                currentlySelected: false,
//            )
//        )
//        psos.append(
//            RealmAccount(
//                uuid: UUID(),
//                accountType: -1,
//                defaultCategory: UUID(),
//                currencyType: CurrencyType.EUR.rawValue,
//                createdAt: date,
//                name: "Euro",
//                currentlySelected: false,
//            )
//        )
//        
//        let expected = MappingErrors.invalidEnumType
//        
//        // When, Then and Verify
//        XCTAssertThrowsError(try AccountMapper.toDomain(from: psos)) { actual in
//            XCTAssertEqual(actual as? MappingErrors, expected)
//        }
//    }
}
