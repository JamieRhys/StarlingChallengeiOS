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
        
        let balanceDto = BalanceDto(
            clearedBalance: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            effectiveBalance: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            pendingTransactions: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            acceptedOverdraft: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            amount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            totalClearedBalance: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            totalEffectiveBalance: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            )
        )
        
        let savingsGoalDto = SavingsGoalDto(
            savingsGoalUid: UUID().uuidString,
            name: "Test Savings Goal",
            target: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            totalSaved: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            savedPercentage: 50,
            state: StateType.ACTIVE.toString(),
        )
        
        let expectedFeed = try feedResponseDto.feedItems.map { item in
            return try FeedItemMapper.toDomain(from: item)
        }
        
        let expectedBalance = try BalanceMapper.toDomain(from: balanceDto)
        
        let expected = Account(
            accountUid: UUID(uuidString: accountDto.accountUid)!,
            accountType: AccountType.PRIMARY,
            defaultCategory: UUID(uuidString: accountDto.defaultCategory)!,
            currency: CurrencyType.GBP,
            createdAt: dateFormatter.date(from: accountDto.createdAt)!,
            name: accountDto.name,
            feed: expectedFeed,
            balance: expectedBalance,
            savingsGoal: try SavingsGoalMapper.toDomain(from: savingsGoalDto),
        )
        
        // When
        let actual: Account = try AccountMapper.toDomain(
            accountDto: accountDto,
            feedResponseDto: feedResponseDto,
            balanceDto: balanceDto,
            savingsGoalDto: savingsGoalDto,
        )
        
        // Then and Verify
        XCTAssertEqual(actual, expected)
    }
    
    func test_DTOtoDomain_givenMalformedAccountUIDField_whenMappingToDomain_thenInvalidUUIDFormatMappingErrorThrown() throws {
        // Setup
        let accountDto = AccountDto(
            accountUid: "non-valid-uuid-string",
            accountType: AccountType.PRIMARY.toString(),
            defaultCategory: UUID().uuidString,
            currency: CurrencyType.GBP.toString(),
            createdAt: dateFormatter.string(from: date),
            name: "Personal"
        )
        
        let feedResponseDto = FeedResponseDto(feedItems: [])
        
        let balanceDto = BalanceDto(
            clearedBalance: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            effectiveBalance: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            pendingTransactions: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            acceptedOverdraft: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            amount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            totalClearedBalance: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            totalEffectiveBalance: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            )
        )
        
        let savingsGoalDto = SavingsGoalDto(
            savingsGoalUid: UUID().uuidString,
            name: "Test Savings Goal",
            target: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            totalSaved: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            savedPercentage: 50,
            state: StateType.ACTIVE.toString(),
        )
        
        let expected = MappingErrors.invalidUUIDFormat
        
        // When, Then and Verify
        XCTAssertThrowsError(
            try AccountMapper.toDomain(
                accountDto: accountDto,
                feedResponseDto: feedResponseDto,
                balanceDto: balanceDto,
                savingsGoalDto: savingsGoalDto,
            )
        ) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    func test_DTOtoDomain_givenMalformedAccountTypeField_whenMappingToDomain_thenInvalidEnumTypeMappingErrorThrown() throws {
        // Setup
        let accountDto = AccountDto(
            accountUid: UUID().uuidString,
            accountType: "PRMARY",
            defaultCategory: UUID().uuidString,
            currency: CurrencyType.GBP.toString(),
            createdAt: dateFormatter.string(from: date),
            name: "Personal"
        )
        
        let feedResponseDto = FeedResponseDto(feedItems: [])
        
        let balanceDto = BalanceDto(
            clearedBalance: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            effectiveBalance: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            pendingTransactions: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            acceptedOverdraft: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            amount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            totalClearedBalance: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            totalEffectiveBalance: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            )
        )
        
        let savingsGoalDto = SavingsGoalDto(
            savingsGoalUid: UUID().uuidString,
            name: "Test Savings Goal",
            target: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            totalSaved: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            savedPercentage: 50,
            state: StateType.ACTIVE.toString(),
        )
        
        let expected = MappingErrors.invalidEnumType
        
        // When, Then and Verify
        XCTAssertThrowsError(
            try AccountMapper.toDomain(
                accountDto: accountDto,
                feedResponseDto: feedResponseDto,
                balanceDto: balanceDto,
                savingsGoalDto: savingsGoalDto,
            )
        ) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
        
    }
    
    func test_DTOtoDomain_givenMalformedDefaultCategoryField_whenMappingToDomain_thenInvalidUUIDFormatMappingErrorThrown() throws {
        // Setup
        let accountDto = AccountDto(
            accountUid: UUID().uuidString,
            accountType: AccountType.PRIMARY.toString(),
            defaultCategory: "non-valid-uuid-string",
            currency: CurrencyType.GBP.toString(),
            createdAt: dateFormatter.string(from: date),
            name: "Personal"
        )
        
        let feedResponseDto = FeedResponseDto(feedItems: [])
        
        let balanceDto = BalanceDto(
            clearedBalance: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            effectiveBalance: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            pendingTransactions: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            acceptedOverdraft: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            amount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            totalClearedBalance: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            totalEffectiveBalance: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            )
        )
        
        let savingsGoalDto = SavingsGoalDto(
            savingsGoalUid: UUID().uuidString,
            name: "Test Savings Goal",
            target: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            totalSaved: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            savedPercentage: 50,
            state: StateType.ACTIVE.toString(),
        )
        
        let expected = MappingErrors.invalidUUIDFormat
        
        // When, Then and Verify
        XCTAssertThrowsError(
            try AccountMapper.toDomain(
                accountDto: accountDto,
                feedResponseDto: feedResponseDto,
                balanceDto: balanceDto,
                savingsGoalDto: savingsGoalDto,
            )
        ) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    func test_DTOtoDomain_givenMalformedCurrencyTypeField_whenMappingToDomain_thenInvalidEnumTypeMappingErrorThrown() throws {
        // Setup
        let accountDto = AccountDto(
            accountUid: UUID().uuidString,
            accountType: AccountType.PRIMARY.toString(),
            defaultCategory: UUID().uuidString,
            currency: "GBO",
            createdAt: dateFormatter.string(from: date),
            name: "Personal"
        )
        
        let feedResponseDto = FeedResponseDto(feedItems: [])
        
        let balanceDto = BalanceDto(
            clearedBalance: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            effectiveBalance: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            pendingTransactions: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            acceptedOverdraft: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            amount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            totalClearedBalance: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            totalEffectiveBalance: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            )
        )
        
        let savingsGoalDto = SavingsGoalDto(
            savingsGoalUid: UUID().uuidString,
            name: "Test Savings Goal",
            target: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            totalSaved: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            savedPercentage: 50,
            state: StateType.ACTIVE.toString(),
        )
        
        let expected = MappingErrors.invalidEnumType
        
        // When, Then and Verify
        XCTAssertThrowsError(
            try AccountMapper.toDomain(
                accountDto: accountDto,
                feedResponseDto: feedResponseDto,
                balanceDto: balanceDto,
                savingsGoalDto: savingsGoalDto,
            )
        ) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
        
    }
    
    func test_DTOtoDomain_givenMalformedCreatedAtField_whenMappingToDomain_thenInvalidDateFormatMappingErrorThrown() throws {
        // Setup
        let accountDto = AccountDto(
            accountUid: UUID().uuidString,
            accountType: AccountType.PRIMARY.toString(),
            defaultCategory: UUID().uuidString,
            currency: CurrencyType.GBP.toString(),
            createdAt: "1902/21/41",
            name: "Personal"
        )
        
        let feedResponseDto = FeedResponseDto(feedItems: [])
        
        let balanceDto = BalanceDto(
            clearedBalance: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            effectiveBalance: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            pendingTransactions: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            acceptedOverdraft: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            amount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            totalClearedBalance: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            totalEffectiveBalance: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            )
        )
        
        let savingsGoalDto = SavingsGoalDto(
            savingsGoalUid: UUID().uuidString,
            name: "Test Savings Goal",
            target: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            totalSaved: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            savedPercentage: 50,
            state: StateType.ACTIVE.toString(),
        )
        
        let expected = MappingErrors.invalidDateFormat
        
        // When, Then and Verify
        XCTAssertThrowsError(
            try AccountMapper.toDomain(
                accountDto: accountDto,
                feedResponseDto: feedResponseDto,
                balanceDto: balanceDto,
                savingsGoalDto: savingsGoalDto,
            )
        ) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    func test_DTOtoDomain_givenNilSavingsGoalDto_whenMapping_thenSavingsGoalIsNil() throws {
        // Setup
        let accountDto = AccountDto(
            accountUid: UUID().uuidString,
            accountType: AccountType.PRIMARY.toString(),
            defaultCategory: UUID().uuidString,
            currency: CurrencyType.GBP.toString(),
            createdAt: dateFormatter.string(from: date),
            name: "Personal"
        )
        
        let feedResponseDto = FeedResponseDto(feedItems: [])
        
        let balanceDto = BalanceDto(
            clearedBalance: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            effectiveBalance: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            pendingTransactions: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            acceptedOverdraft: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            amount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            totalClearedBalance: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            totalEffectiveBalance: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            )
        )
        
        let savingsGoalDto = SavingsGoalDto(
            savingsGoalUid: UUID().uuidString,
            name: "Test Savings Goal",
            target: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            totalSaved: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            savedPercentage: 50,
            state: StateType.ACTIVE.toString(),
        )
        
        let expected = Account(
            accountUid: UUID(uuidString: accountDto.accountUid)!,
            accountType: AccountType.from(string: accountDto.accountType)!,
            defaultCategory: UUID(uuidString: accountDto.defaultCategory)!,
            currency: CurrencyType.from(string: accountDto.currency)!,
            createdAt: dateFormatter.date(from: accountDto.createdAt)!,
            name: accountDto.name,
            feed: [],
            balance: try BalanceMapper.toDomain(from: balanceDto),
            savingsGoal: try SavingsGoalMapper.toDomain(from: savingsGoalDto),
        )
        
        // When
        let actual = try AccountMapper.toDomain(
            accountDto: accountDto,
            feedResponseDto: feedResponseDto,
            balanceDto: balanceDto,
            savingsGoalDto: savingsGoalDto
        )
        
        // Then and verify
        XCTAssertEqual(actual, expected)
    }
    
    // Persistence Store Object to Domain Object

    
    func test_PersistenceStoreToDomain_givenValidParams_whenSuccessfullyMapping_thenReturnsExpectedDomainObject() throws {
        // Setup
        let pso = RealmAccount(
            uuid: UUID(),
            accountType: AccountType.PRIMARY.rawValue,
            defaultCategory: UUID(),
            currencyType: CurrencyType.GBP.rawValue,
            createdAt: date,
            name: "Personal",
            feed: List<RealmFeedItem>(),
            balance: RealmBalance(
                clearedBalance: RealmCurrencyAndAmount(
                    currency: CurrencyType.GBP.rawValue,
                    minorUnits: 400
                ),
                effectiveBalance: RealmCurrencyAndAmount(
                    currency: CurrencyType.GBP.rawValue,
                    minorUnits: 400
                ),
                pendingTransactions: RealmCurrencyAndAmount(
                    currency: CurrencyType.GBP.rawValue,
                    minorUnits: 400
                )
            ),
            savingsGoal: RealmSavingsGoal(
                uuid: UUID(),
                name: "Test Savings Goal",
                target: RealmCurrencyAndAmount(
                    currency: CurrencyType.GBP.rawValue,
                    minorUnits: 400
                ),
                totalSaved: RealmCurrencyAndAmount(
                    currency: CurrencyType.GBP.rawValue,
                    minorUnits: 400
                ),
                savedPercentage: 50,
                state: StateType.ACTIVE.rawValue,
            )
        )
        
        let savingsGoal = RealmSavingsGoal(
            uuid: pso.savingsGoal!.uuid,
            name: "Test Savings Goal",
            target: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            totalSaved: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            savedPercentage: 50,
            state: StateType.ACTIVE.rawValue,
        )
        
        let expected = Account(
            accountUid: pso.uuid,
            accountType: AccountType.PRIMARY,
            defaultCategory: pso.defaultCategory,
            currency: CurrencyType.GBP,
            createdAt: pso.createdAt,
            name: pso.name,
            feed: [],
            balance: try BalanceMapper.toDomain(from: pso.balance!),
            savingsGoal: try SavingsGoalMapper.toDomain(from: savingsGoal),
        )
        
        // When
        let actual = try AccountMapper.toDomain(from: pso)
        
        XCTAssertEqual(actual, expected)
    }
    
    func test_PersistenceStoreToDomain_givenMalformedAccountType_whenMapping_thenInvalidEnumTypeMappingErrorThrown() throws {
        // Setup
        let pso = RealmAccount(
            uuid: UUID(),
            accountType: -1,
            defaultCategory: UUID(),
            currencyType: CurrencyType.GBP.rawValue,
            createdAt: date,
            name: "Personal",
            feed: List<RealmFeedItem>(),
            balance: RealmBalance(
                clearedBalance: RealmCurrencyAndAmount(
                    currency: CurrencyType.GBP.rawValue,
                    minorUnits: 400
                ),
                effectiveBalance: RealmCurrencyAndAmount(
                    currency: CurrencyType.GBP.rawValue,
                    minorUnits: 400
                ),
                pendingTransactions: RealmCurrencyAndAmount(
                    currency: CurrencyType.GBP.rawValue,
                    minorUnits: 400
                )
            ),
            savingsGoal: RealmSavingsGoal(
                uuid: UUID(),
                name: "Test Savings Goal",
                target: RealmCurrencyAndAmount(
                    currency: CurrencyType.GBP.rawValue,
                    minorUnits: 400
                ),
                totalSaved: RealmCurrencyAndAmount(
                    currency: CurrencyType.GBP.rawValue,
                    minorUnits: 400
                ),
                savedPercentage: 50,
                state: StateType.ACTIVE.rawValue,
            )
        )
        
        let expected = MappingErrors.invalidEnumType
        
        // When
        XCTAssertThrowsError(try AccountMapper.toDomain(from: pso)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    func test_PersistenceStoreToDomain_givenMalformedCurrencyType_whenMapping_thenInvalidEnumTypeMappingErrorThrown() throws {
        // Setup
        let pso = RealmAccount(
            uuid: UUID(),
            accountType: AccountType.PRIMARY.rawValue,
            defaultCategory: UUID(),
            currencyType: -1,
            createdAt: date,
            name: "Personal",
            feed: List<RealmFeedItem>(),
            balance: RealmBalance(
                clearedBalance: RealmCurrencyAndAmount(
                    currency: CurrencyType.GBP.rawValue,
                    minorUnits: 400
                ),
                effectiveBalance: RealmCurrencyAndAmount(
                    currency: CurrencyType.GBP.rawValue,
                    minorUnits: 400
                ),
                pendingTransactions: RealmCurrencyAndAmount(
                    currency: CurrencyType.GBP.rawValue,
                    minorUnits: 400
                )
            ),
            savingsGoal: RealmSavingsGoal(
                uuid: UUID(),
                name: "Test Savings Goal",
                target: RealmCurrencyAndAmount(
                    currency: CurrencyType.GBP.rawValue,
                    minorUnits: 400
                ),
                totalSaved: RealmCurrencyAndAmount(
                    currency: CurrencyType.GBP.rawValue,
                    minorUnits: 400
                ),
                savedPercentage: 50,
                state: StateType.ACTIVE.rawValue,
            )
        )
        
        let expected = MappingErrors.invalidEnumType
        
        // When
        XCTAssertThrowsError(try AccountMapper.toDomain(from: pso)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
}
