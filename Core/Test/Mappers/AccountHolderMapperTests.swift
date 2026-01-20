//
//  AccountHolderMapperTests.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 24/12/2025.
//

import XCTest
import RealmSwift
@testable import Core

final class AccountHolderMapperTests: XCTestCase {
// MARK: Setup and Teardown
    
    private var dateFormatter: DateFormatter!
    private var isoDateFormatter: ISO8601DateFormatter!
    private var date: Date!
    
    override func setUp() {
        dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd"
        isoDateFormatter = ISO8601DateFormatter()
        isoDateFormatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        date = Date()
    }
    
// MARK: - Tests
    
    // DTO to Domain
    
        // Valid Params
    
    func test_DTOtoDomain_givenValidParams_whenSuccessfullyMapping_thenReturnsExpectedDomainObject() throws {
        // Setup
        let accountHolderDto = AccountHolderDto(
            accountHolderUid: UUID().uuidString,
            accountHolderType: AccountHolderType.INDIVIDUAL.toString().uppercased(),
        )
        
        let individualDto = IndividualDto(
            title: "Mr",
            firstName: "Joe",
            lastName: "Bloggs",
            dateOfBirth: "1980-01-01",
            email: "joe.bloggs@example.com",
            phone: "07900000001",
        )
    
        let accountDto = AccountDto(
            accountUid: UUID().uuidString,
            accountType: AccountType.PRIMARY.toString(),
            defaultCategory: UUID().uuidString,
            currency: CurrencyType.GBP.toString(),
            createdAt: "2025-08-17T21:00:11.853Z",
            name: "Personal"
        )
        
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
            state: StateType.ACTIVE.toString()
        )
        
        let expectedAccount = Account(
            accountUid: UUID(uuidString: accountDto.accountUid)!,
            accountType: AccountType.from(string: accountDto.accountType)!,
            defaultCategory: UUID(uuidString: accountDto.defaultCategory)!,
            currency: CurrencyType.from(string: accountDto.currency)!,
            createdAt: isoDateFormatter.date(from: accountDto.createdAt)!,
            name: accountDto.name,
            feed: [],
            balance: Balance(
                clearedBalance: CurrencyAndAmount(
                    currency: CurrencyType.from(string: balanceDto.clearedBalance.currency)!,
                    minorUnits: balanceDto.clearedBalance.minorUnits,
                ),
                effectiveBalance: CurrencyAndAmount(
                    currency: CurrencyType.from(string: balanceDto.effectiveBalance.currency)!,
                    minorUnits: balanceDto.effectiveBalance.minorUnits,
                ),
                pendingTransactions: CurrencyAndAmount(
                    currency: CurrencyType.from(string: balanceDto.pendingTransactions.currency)!,
                    minorUnits: balanceDto.pendingTransactions.minorUnits,
                )
            ),
            savingsGoal: try SavingsGoalMapper.toDomain(from: savingsGoalDto)
        )
        
        let expected = AccountHolder(
            uuid: UUID(uuidString: accountHolderDto.accountHolderUid)!,
            title: individualDto.title,
            firstName: individualDto.firstName,
            lastName: individualDto.lastName,
            dateOfBirth: dateFormatter.date(from: "1980-01-01")!,
            email: individualDto.email,
            phone: individualDto.phone,
            accountType: AccountHolderType.INDIVIDUAL,
            account: Account(
                accountUid: expectedAccount.accountUid,
                accountType: expectedAccount.accountType,
                defaultCategory: expectedAccount.defaultCategory,
                currency: expectedAccount.currency,
                createdAt: expectedAccount.createdAt,
                name: expectedAccount.name,
                feed: expectedAccount.feed,
                balance: expectedAccount.balance,
                savingsGoal: expectedAccount.savingsGoal,
            )
        )
        
        // When
        let actual: AccountHolder = try AccountHolderMapper.toDomain(
            accountHolderDto: accountHolderDto,
            individualDto: individualDto,
            accountDto: accountDto,
            feedResponseDto: FeedResponseDto(feedItems: []),
            balanceDto: balanceDto,
            savingsGoalDto: savingsGoalDto,
        )
        
        XCTAssertEqual(actual.uuid, expected.uuid)
        XCTAssertEqual(actual.title, expected.title)
        XCTAssertEqual(actual.firstName, expected.firstName)
        XCTAssertEqual(actual.lastName, expected.lastName)
        XCTAssertEqual(actual.dateOfBirth, expected.dateOfBirth)
        XCTAssertEqual(actual.email, expected.email)
        XCTAssertEqual(actual.phone, expected.phone)
        XCTAssertEqual(actual.accountType, expected.accountType)
        XCTAssertEqual(actual.account, expected.account)
    }
    
        // Date of Birth
    
    func test_DTOtoDomain_givenMalformedDateOfBirthField_whenMappingToDomain_thenInvalidDateFormatMappingErrorThrown() throws {
        // Setup
        let accountHolderDto = AccountHolderDto(
            accountHolderUid: UUID().uuidString,
            accountHolderType: AccountHolderType.INDIVIDUAL.toString().uppercased(),
        )
        
        let individualDto = IndividualDto(
            title: "Mr",
            firstName: "Joe",
            lastName: "Bloggs",
            dateOfBirth: "01-01-1980",
            email: "joe.bloggs@example.com",
            phone: "07900000001",
        )
        
        let accountDto = AccountDto(
            accountUid: UUID().uuidString,
            accountType: AccountType.PRIMARY.toString(),
            defaultCategory: UUID().uuidString,
            currency: CurrencyType.GBP.toString(),
            createdAt: "2025-08-17T21:00:11.853Z",
            name: "Personal"
        )
        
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
        
        let expected = MappingErrors.invalidDateFormat
        
        // When, Then and Verify
        XCTAssertThrowsError(
            try AccountHolderMapper.toDomain(
                accountHolderDto: accountHolderDto,
                individualDto: individualDto,
                accountDto: accountDto,
                feedResponseDto: FeedResponseDto(feedItems: []),
                balanceDto: balanceDto,
                savingsGoalDto: nil,
            )
        ) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    func test_DTOtoDomain_givenEmptyDateOfBirthField_whenMappingToDomain_thenInvalidDateFormatMappingErrorThrown() throws {
        // Setup
        let accountHolderDto = AccountHolderDto(
            accountHolderUid: UUID().uuidString,
            accountHolderType: AccountHolderType.INDIVIDUAL.toString().uppercased(),
        )
        
        let individualDto = IndividualDto(
            title: "Mr",
            firstName: "Joe",
            lastName: "Bloggs",
            dateOfBirth: "",
            email: "joe.bloggs@example.com",
            phone: "07900000001",
        )
        
        let accountDto = AccountDto(
            accountUid: UUID().uuidString,
            accountType: AccountType.PRIMARY.toString(),
            defaultCategory: UUID().uuidString,
            currency: CurrencyType.GBP.toString(),
            createdAt: "2025-08-17T21:00:11.853Z",
            name: "Personal"
        )
        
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
        
        let expected = MappingErrors.invalidDateFormat
        
        // When, Then and Verify
        XCTAssertThrowsError(
            try AccountHolderMapper.toDomain(
                accountHolderDto: accountHolderDto,
                individualDto: individualDto,
                accountDto: accountDto,
                feedResponseDto: FeedResponseDto(feedItems: []),
                balanceDto: balanceDto,
                savingsGoalDto: nil,
            )
        ) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
        // UUID
    
    func test_DTOtoDomain_givenMalformedUUIDField_whenMappingToDomain_thenInvalidDateFormatMappingErrorThrown() throws {
        // Setup
        let accountHolderDto = AccountHolderDto(
            accountHolderUid: "UUID-9345668-121212-403359835",
            accountHolderType: AccountHolderType.INDIVIDUAL.toString().uppercased(),
        )
        
        let individualDto = IndividualDto(
            title: "Mr",
            firstName: "Joe",
            lastName: "Bloggs",
            dateOfBirth: "1980-01-01",
            email: "joe.bloggs@example.com",
            phone: "07900000001",
        )
        
        let accountDto = AccountDto(
            accountUid: UUID().uuidString,
            accountType: AccountType.PRIMARY.toString(),
            defaultCategory: UUID().uuidString,
            currency: CurrencyType.GBP.toString(),
            createdAt: "2025-08-17T21:00:11.853Z",
            name: "Personal"
        )
        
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
        
        let expected = MappingErrors.invalidUUIDFormat
        
        // When, Then and Verify
        XCTAssertThrowsError(
            try AccountHolderMapper.toDomain(
                accountHolderDto: accountHolderDto,
                individualDto: individualDto,
                accountDto: accountDto,
                feedResponseDto: FeedResponseDto(feedItems: []),
                balanceDto: balanceDto,
                savingsGoalDto: nil,
            )
        ) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    func test_DTOtoDomain_givenEmptyUUIDField_whenMappingToDomain_thenInvalidDateFormatMappingErrorThrown() throws {
        // Setup
        let accountHolderDto = AccountHolderDto(
            accountHolderUid: "",
            accountHolderType: AccountHolderType.INDIVIDUAL.toString().uppercased(),
        )
        
        let individualDto = IndividualDto(
            title: "Mr",
            firstName: "Joe",
            lastName: "Bloggs",
            dateOfBirth: "1980-01-01",
            email: "joe.bloggs@example.com",
            phone: "07900000001",
        )
        
        let accountDto = AccountDto(
            accountUid: UUID().uuidString,
            accountType: AccountType.PRIMARY.toString(),
            defaultCategory: UUID().uuidString,
            currency: CurrencyType.GBP.toString(),
            createdAt: "2025-08-17T21:00:11.853Z",
            name: "Personal"
        )
        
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
        
        let expected = MappingErrors.invalidUUIDFormat
        
        // When, Then and Verify
        XCTAssertThrowsError(
            try AccountHolderMapper.toDomain(
                accountHolderDto: accountHolderDto,
                individualDto: individualDto,
                accountDto: accountDto,
                feedResponseDto: FeedResponseDto(feedItems: []),
                balanceDto: balanceDto,
                savingsGoalDto: nil,
            )
        ) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
        // Account Type
    
    func test_DTOtoDomain_givenMalformedAccountTypeField_whenMappingToDomain_thenInvalidDateFormatMappingErrorThrown() throws {
        // Setup
        let accountHolderDto = AccountHolderDto(
            accountHolderUid: UUID().uuidString,
            accountHolderType: "INDIVDUAL",
        )
        
        let individualDto = IndividualDto(
            title: "Mr",
            firstName: "Joe",
            lastName: "Bloggs",
            dateOfBirth: "1980-01-01",
            email: "joe.bloggs@example.com",
            phone: "07900000001",
        )
        
        let accountDto = AccountDto(
            accountUid: UUID().uuidString,
            accountType: AccountType.PRIMARY.toString(),
            defaultCategory: UUID().uuidString,
            currency: CurrencyType.GBP.toString(),
            createdAt: "2025-08-17T21:00:11.853Z",
            name: "Personal"
        )
        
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
        
        let expected = MappingErrors.invalidEnumType
        
        // When, Then and Verify
        XCTAssertThrowsError(
            try AccountHolderMapper.toDomain(
                accountHolderDto: accountHolderDto,
                individualDto: individualDto,
                accountDto: accountDto,
                feedResponseDto: FeedResponseDto(feedItems: []),
                balanceDto: balanceDto,
                savingsGoalDto: nil,
            )
        ) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    func test_DTOtoDomain_givenEmptyAccountTypeField_whenMappingToDomain_thenInvalidDateFormatMappingErrorThrown() throws {
        // Setup
        let accountHolderDto = AccountHolderDto(
            accountHolderUid: UUID().uuidString,
            accountHolderType: "",
        )
        
        let individualDto = IndividualDto(
            title: "Mr",
            firstName: "Joe",
            lastName: "Bloggs",
            dateOfBirth: "1980-01-01",
            email: "joe.bloggs@example.com",
            phone: "07900000001",
        )
        
        let accountDto = AccountDto(
            accountUid: UUID().uuidString,
            accountType: AccountType.PRIMARY.toString(),
            defaultCategory: UUID().uuidString,
            currency: CurrencyType.GBP.toString(),
            createdAt: "2025-08-17T21:00:11.853Z",
            name: "Personal"
        )
        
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
        
        let expected = MappingErrors.invalidEnumType
        
        // When, Then and Verify
        XCTAssertThrowsError(
            try AccountHolderMapper.toDomain(
                accountHolderDto: accountHolderDto,
                individualDto: individualDto,
                accountDto: accountDto,
                feedResponseDto: FeedResponseDto(feedItems: []),
                balanceDto: balanceDto,
                savingsGoalDto: nil,
            )
        ) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
        // Title
    
    func test_DTOtoDomain_givenEmptyTitleField_whenMappingToDomain_thenInvalidDateFormatMappingErrorThrown() throws {
        // Setup
        let accountHolderDto = AccountHolderDto(
            accountHolderUid: UUID().uuidString,
            accountHolderType: AccountHolderType.INDIVIDUAL.toString().uppercased(),
        )
        
        let individualDto = IndividualDto(
            title: "",
            firstName: "Joe",
            lastName: "Bloggs",
            dateOfBirth: "1980-01-01",
            email: "joe.bloggs@example.com",
            phone: "07900000001",
        )
        
        let accountDto = AccountDto(
            accountUid: UUID().uuidString,
            accountType: AccountType.PRIMARY.toString(),
            defaultCategory: UUID().uuidString,
            currency: CurrencyType.GBP.toString(),
            createdAt: "2025-08-17T21:00:11.853Z",
            name: "Personal"
        )
        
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
        
        let expected = MappingErrors.stringFieldIsNilOrEmpty
        
        // When, Then and Verify
        XCTAssertThrowsError(
            try AccountHolderMapper.toDomain(
                accountHolderDto: accountHolderDto,
                individualDto: individualDto,
                accountDto: accountDto,
                feedResponseDto: FeedResponseDto(feedItems: []),
                balanceDto: balanceDto,
                savingsGoalDto: nil,
            )
        ) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
        // First Name

    func test_DTOtoDomain_givenEmptyFirstNameField_whenMappingToDomain_thenInvalidDateFormatMappingErrorThrown() throws {
        // Setup
        let accountHolderDto = AccountHolderDto(
            accountHolderUid: UUID().uuidString,
            accountHolderType: AccountHolderType.INDIVIDUAL.toString().uppercased(),
        )
        
        let individualDto = IndividualDto(
            title: "Mr",
            firstName: "",
            lastName: "Bloggs",
            dateOfBirth: "1980-01-01",
            email: "joe.bloggs@example.com",
            phone: "07900000001",
        )
        
        let accountDto = AccountDto(
            accountUid: UUID().uuidString,
            accountType: AccountType.PRIMARY.toString(),
            defaultCategory: UUID().uuidString,
            currency: CurrencyType.GBP.toString(),
            createdAt: "2025-08-17T21:00:11.853Z",
            name: "Personal"
        )
        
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
        
        let expected = MappingErrors.stringFieldIsNilOrEmpty
        
        // When, Then and Verify
        XCTAssertThrowsError(
            try AccountHolderMapper.toDomain(
                accountHolderDto: accountHolderDto,
                individualDto: individualDto,
                accountDto: accountDto,
                feedResponseDto: FeedResponseDto(feedItems: []),
                balanceDto: balanceDto,
                savingsGoalDto: nil,
            )
        ) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
        // Last Name

    func test_DTOtoDomain_givenEmptyLastNameField_whenMappingToDomain_thenInvalidDateFormatMappingErrorThrown() throws {
        // Setup
        let accountHolderDto = AccountHolderDto(
            accountHolderUid: UUID().uuidString,
            accountHolderType: AccountHolderType.INDIVIDUAL.toString().uppercased(),
        )
        
        let individualDto = IndividualDto(
            title: "Mr",
            firstName: "Joe",
            lastName: "",
            dateOfBirth: "1980-01-01",
            email: "joe.bloggs@example.com",
            phone: "07900000001",
        )
        
        let accountDto = AccountDto(
            accountUid: UUID().uuidString,
            accountType: AccountType.PRIMARY.toString(),
            defaultCategory: UUID().uuidString,
            currency: CurrencyType.GBP.toString(),
            createdAt: "2025-08-17T21:00:11.853Z",
            name: "Personal"
        )
        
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
        
        let expected = MappingErrors.stringFieldIsNilOrEmpty
        
        // When, Then and Verify
        XCTAssertThrowsError(
            try AccountHolderMapper.toDomain(
                accountHolderDto: accountHolderDto,
                individualDto: individualDto,
                accountDto: accountDto,
                feedResponseDto: FeedResponseDto(feedItems: []),
                balanceDto: balanceDto,
                savingsGoalDto: nil,
            )
        ) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
        // Email

    func test_DTOtoDomain_givenEmptyEmailField_whenMappingToDomain_thenInvalidDateFormatMappingErrorThrown() throws {
        // Setup
        let accountHolderDto = AccountHolderDto(
            accountHolderUid: UUID().uuidString,
            accountHolderType: AccountHolderType.INDIVIDUAL.toString().uppercased(),
        )
        
        let individualDto = IndividualDto(
            title: "Mr",
            firstName: "Joe",
            lastName: "Bloggs",
            dateOfBirth: "1980-01-01",
            email: "",
            phone: "07900000001",
        )
        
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
        
        let accountDto = AccountDto(
            accountUid: UUID().uuidString,
            accountType: AccountType.PRIMARY.toString(),
            defaultCategory: UUID().uuidString,
            currency: CurrencyType.GBP.toString(),
            createdAt: "2025-08-17T21:00:11.853Z",
            name: "Personal"
        )
        
        let expected = MappingErrors.stringFieldIsNilOrEmpty
        
        // When, Then and Verify
        XCTAssertThrowsError(
            try AccountHolderMapper.toDomain(
                accountHolderDto: accountHolderDto,
                individualDto: individualDto,
                accountDto: accountDto,
                feedResponseDto: FeedResponseDto(feedItems: []),
                balanceDto: balanceDto,
                savingsGoalDto: nil,
            )
        ) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
        // Title

    func test_DTOtoDomain_givenEmptyPhoneField_whenMappingToDomain_thenInvalidDateFormatMappingErrorThrown() throws {
        // Setup
        let accountHolderDto = AccountHolderDto(
            accountHolderUid: UUID().uuidString,
            accountHolderType: AccountHolderType.INDIVIDUAL.toString().uppercased(),
        )
        
        let individualDto = IndividualDto(
            title: "Mr",
            firstName: "Joe",
            lastName: "Bloggs",
            dateOfBirth: "1980-01-01",
            email: "joe.bloggs@example.com",
            phone: "",
        )
        
        let accountDto = AccountDto(
            accountUid: UUID().uuidString,
            accountType: AccountType.PRIMARY.toString(),
            defaultCategory: UUID().uuidString,
            currency: CurrencyType.GBP.toString(),
            createdAt: "2025-08-17T21:00:11.853Z",
            name: "Personal"
        )
        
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
        
        let expected = MappingErrors.stringFieldIsNilOrEmpty
        
        // When, Then and Verify
        XCTAssertThrowsError(
            try AccountHolderMapper.toDomain(
                accountHolderDto: accountHolderDto,
                individualDto: individualDto,
                accountDto: accountDto,
                feedResponseDto: FeedResponseDto(feedItems: []),
                balanceDto: balanceDto,
                savingsGoalDto: nil,
            )
        ) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    // Persistence Store Object to Domain Object
    
        // Valid Params
    
    func test_PersistenceStoreToDomain_givenValidParams_whenSuccessfullyMapping_thenReturnsExpectedDomainObject() throws {
        // Setup
        let pso = RealmAccountHolder(
            uuid: UUID(),
            title: "Mr",
            firstName: "Joe",
            lastName: "Bloggs",
            dateOfBirth: dateFormatter.date(from: "1980-01-01")!,
            email: "joe.bloggs@example.com",
            phone: "07900000001",
            accountType: AccountHolderType.INDIVIDUAL.rawValue,
            account: RealmAccount(
                uuid: UUID(),
                accountType: AccountType.ADDITIONAL.rawValue,
                defaultCategory: UUID(),
                currencyType: CurrencyType.EUR.rawValue,
                createdAt: isoDateFormatter.date(from: "2025-08-17T21:00:11.853Z")!,
                name: "Additional",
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
                    state: StateType.ACTIVE.rawValue
                )
            ),
        )
        
        let expected = AccountHolder(
            uuid: pso.uuid,
            title: pso.title,
            firstName: pso.firstName,
            lastName: pso.lastName,
            dateOfBirth: pso.dateOfBirth,
            email: pso.email,
            phone: pso.phone,
            accountType: AccountHolderType.INDIVIDUAL,
            account: Account(
                accountUid: pso.uuid,
                accountType: AccountType(rawValue: pso.account!.accountType)!,
                defaultCategory: pso.account!.defaultCategory,
                currency: CurrencyType(rawValue: pso.account!.currencyType)!,
                createdAt: pso.account!.createdAt,
                name: pso.account!.name,
                feed: [],
                balance: try BalanceMapper.toDomain(from: pso.account!.balance!),
                savingsGoal: try SavingsGoalMapper.toDomain(from: pso.account!.savingsGoal!)
            ),
        )
        
        // When
        let actual: AccountHolder = try AccountHolderMapper.toDomain(object: pso)
        
        XCTAssertEqual(actual.uuid, expected.uuid)
        XCTAssertEqual(actual.title, expected.title)
        XCTAssertEqual(actual.firstName, expected.firstName)
        XCTAssertEqual(actual.lastName, expected.lastName)
        XCTAssertEqual(actual.dateOfBirth, expected.dateOfBirth)
        XCTAssertEqual(actual.email, expected.email)
        XCTAssertEqual(actual.phone, expected.phone)
        XCTAssertEqual(actual.accountType, expected.accountType)
    }
    
        // Account Type

    func test_PersistenceStoreToDomain_givenNegativeAccountType_whenSuccessfullyMapping_thenReturnsExpectedDomainObject() throws {
        // Setup
        let pso = RealmAccountHolder(
            uuid: UUID(),
            title: "Mr",
            firstName: "Joe",
            lastName: "Bloggs",
            dateOfBirth: dateFormatter.date(from: "1980-01-01")!,
            email: "joe.bloggs@example.com",
            phone: "07900000001",
            accountType: -1,
            account: RealmAccount(
                uuid: UUID(),
                accountType: AccountType.ADDITIONAL.rawValue,
                defaultCategory: UUID(),
                currencyType: CurrencyType.EUR.rawValue,
                createdAt: isoDateFormatter.date(from: "2025-08-17T21:00:11.853Z")!,
                name: "Additional",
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
                savingsGoal: nil,
            ),
        )
        
        let expected = MappingErrors.invalidEnumType
        
        // When, Then and Verify
        XCTAssertThrowsError(try AccountHolderMapper.toDomain(object: pso)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }

    func test_PersistenceStoreToDomain_givenOutOfBoundsAccountType_whenSuccessfullyMapping_thenReturnsExpectedDomainObject() throws {
        // Setup
        let pso = RealmAccountHolder(
            uuid: UUID(),
            title: "Mr",
            firstName: "Joe",
            lastName: "Bloggs",
            dateOfBirth: dateFormatter.date(from: "1980-01-01")!,
            email: "joe.bloggs@example.com",
            phone: "07900000001",
            accountType: AccountHolderType.allCases.count + 5,
            account: RealmAccount(
                uuid: UUID(),
                accountType: AccountType.ADDITIONAL.rawValue,
                defaultCategory: UUID(),
                currencyType: CurrencyType.EUR.rawValue,
                createdAt: isoDateFormatter.date(from: "2025-08-17T21:00:11.853Z")!,
                name: "Additional",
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
                savingsGoal: nil,
            ),
        )
        
        let expected = MappingErrors.invalidEnumType
        
        // When, Then and Verify
        XCTAssertThrowsError(try AccountHolderMapper.toDomain(object: pso)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    // Domain to Persistence Store Object
    
    func test_domainToPersistenceStore_givenValidData_whenSuccessfullyMapping_thenReturnsExpectedObject() throws {
        // Setup
        let domain = AccountHolder(
            uuid: UUID(),
            title: "Mr",
            firstName: "Joe",
            lastName: "Bloggs",
            dateOfBirth: dateFormatter.date(from: "1980-01-01")!,
            email: "joe.bloggs@example.com",
            phone: "07900000001",
            accountType: AccountHolderType.INDIVIDUAL,
            account: Account(
                accountUid: UUID(),
                accountType: AccountType.PRIMARY,
                defaultCategory: UUID(),
                currency: CurrencyType.GBP,
                createdAt: date,
                name: "Personal",
                currentlySelected: true,
                feed: [],
                balance: Balance(
                    clearedBalance: CurrencyAndAmount(
                        currency: CurrencyType.GBP,
                        minorUnits: 400
                    ),
                    effectiveBalance: CurrencyAndAmount(
                        currency: CurrencyType.GBP,
                        minorUnits: 400
                    ),
                    pendingTransactions: CurrencyAndAmount(
                        currency: CurrencyType.GBP,
                        minorUnits: 400
                    )
                ),
                savingsGoal: nil,
            )
        )
        
        let expected = RealmAccountHolder(
            uuid: domain.uuid,
            title: domain.title,
            firstName: domain.firstName,
            lastName: domain.lastName,
            dateOfBirth: domain.dateOfBirth,
            email: domain.email,
            phone: domain.phone,
            accountType: domain.accountType.rawValue,
            account: try AccountMapper.toPersistence(from: domain.account),
        )
        
        // When
        let actual = try AccountHolderMapper.toPersistence(object: domain)
        
        print("Domain UUID: \(domain.uuid)")
        print("Expected UUID: \(expected.uuid)")
        print("Actual UUID: \(actual.uuid)")
        
        XCTAssertEqual(actual.uuid, expected.uuid)
        XCTAssertEqual(actual.title, expected.title)
        XCTAssertEqual(actual.firstName, expected.firstName)
        XCTAssertEqual(actual.lastName, expected.lastName)
        XCTAssertEqual(actual.dateOfBirth, expected.dateOfBirth)
        XCTAssertEqual(actual.email, expected.email)
        XCTAssertEqual(actual.phone, expected.phone)
        XCTAssertEqual(actual.accountType, expected.accountType)
    }
}
