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
    
        let accountsResponseDto = AccountsResponseDto(accounts: [
            AccountDto(
                accountUid: UUID().uuidString,
                accountType: AccountType.PRIMARY.toString(),
                defaultCategory: UUID().uuidString,
                currency: CurrencyType.GBP.toString(),
                createdAt: "2025-08-17T21:00:11.853Z",
                name: "Personal"
            ),
            AccountDto(
                accountUid: UUID().uuidString,
                accountType: AccountType.ADDITIONAL.toString(),
                defaultCategory: UUID().uuidString,
                currency: CurrencyType.EUR.toString(),
                createdAt: "2025-08-17T21:00:11.853Z",
                name: "Additional"
            ),
        ])
        
        var expectedAccounts: [Account] = []
        for i in 0..<accountsResponseDto.accounts.count {
            expectedAccounts.append(
                Account(
                    accountUid: UUID(uuidString: accountsResponseDto.accounts[i].accountUid)!,
                    accountType: AccountType.from(string: accountsResponseDto.accounts[i].accountType)!,
                    defaultCategory: UUID(uuidString: accountsResponseDto.accounts[i].defaultCategory)!,
                    currency: CurrencyType.from(string: accountsResponseDto.accounts[i].currency)!,
                    createdAt: isoDateFormatter.date(from: accountsResponseDto.accounts[i].createdAt)!,
                    name: accountsResponseDto.accounts[i].name
                )
            )
        }
        
        let expected = AccountHolder(
            uuid: UUID(uuidString: accountHolderDto.accountHolderUid)!,
            title: individualDto.title,
            firstName: individualDto.firstName,
            lastName: individualDto.lastName,
            dateOfBirth: dateFormatter.date(from: "1980-01-01")!,
            email: individualDto.email,
            phone: individualDto.phone,
            accountType: AccountHolderType.INDIVIDUAL,
            accounts: [
                Account(
                    accountUid: expectedAccounts[0].accountUid,
                    accountType: expectedAccounts[0].accountType,
                    defaultCategory: expectedAccounts[0].defaultCategory,
                    currency: expectedAccounts[0].currency,
                    createdAt: expectedAccounts[0].createdAt,
                    name: expectedAccounts[0].name
                ),
                Account(
                    accountUid: expectedAccounts[1].accountUid,
                    accountType: expectedAccounts[1].accountType,
                    defaultCategory: expectedAccounts[1].defaultCategory,
                    currency: expectedAccounts[1].currency,
                    createdAt: expectedAccounts[1].createdAt,
                    name: expectedAccounts[1].name
                ),
            ]
        )
        
        // When
        let actual: AccountHolder = try AccountHolderMapper.toDomain(
            accountHolderDto: accountHolderDto,
            individualDto: individualDto,
            accountsDto: accountsResponseDto,
        )
        
        XCTAssertEqual(actual.uuid, expected.uuid)
        XCTAssertEqual(actual.title, expected.title)
        XCTAssertEqual(actual.firstName, expected.firstName)
        XCTAssertEqual(actual.lastName, expected.lastName)
        XCTAssertEqual(actual.dateOfBirth, expected.dateOfBirth)
        XCTAssertEqual(actual.email, expected.email)
        XCTAssertEqual(actual.phone, expected.phone)
        XCTAssertEqual(actual.accountType, expected.accountType)
        XCTAssertEqual(actual.accounts, expected.accounts)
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
        
        let accountsResponseDto = AccountsResponseDto(accounts: [
            AccountDto(
                accountUid: UUID().uuidString,
                accountType: AccountType.PRIMARY.toString(),
                defaultCategory: UUID().uuidString,
                currency: CurrencyType.GBP.toString(),
                createdAt: dateFormatter.string(from: Date()),
                name: "Personal"
            ),
            AccountDto(
                accountUid: UUID().uuidString,
                accountType: AccountType.ADDITIONAL.toString(),
                defaultCategory: UUID().uuidString,
                currency: CurrencyType.EUR.toString(),
                createdAt: dateFormatter.string(from: Date()),
                name: "Additional"
            ),
        ])
        
        let expected = MappingErrors.invalidDateFormat
        
        // When, Then and Verify
        XCTAssertThrowsError(
            try AccountHolderMapper.toDomain(
                accountHolderDto: accountHolderDto,
                individualDto: individualDto,
                accountsDto: accountsResponseDto,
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
        
        let accountsResponseDto = AccountsResponseDto(accounts: [
            AccountDto(
                accountUid: UUID().uuidString,
                accountType: AccountType.PRIMARY.toString(),
                defaultCategory: UUID().uuidString,
                currency: CurrencyType.GBP.toString(),
                createdAt: dateFormatter.string(from: Date()),
                name: "Personal"
            ),
            AccountDto(
                accountUid: UUID().uuidString,
                accountType: AccountType.ADDITIONAL.toString(),
                defaultCategory: UUID().uuidString,
                currency: CurrencyType.EUR.toString(),
                createdAt: dateFormatter.string(from: Date()),
                name: "Additional"
            ),
        ])
        
        let expected = MappingErrors.invalidDateFormat
        
        // When, Then and Verify
        XCTAssertThrowsError(
            try AccountHolderMapper.toDomain(
                accountHolderDto: accountHolderDto,
                individualDto: individualDto,
                accountsDto: accountsResponseDto,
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
        
        let accountsResponseDto = AccountsResponseDto(accounts: [
            AccountDto(
                accountUid: UUID().uuidString,
                accountType: AccountType.PRIMARY.toString(),
                defaultCategory: UUID().uuidString,
                currency: CurrencyType.GBP.toString(),
                createdAt: dateFormatter.string(from: Date()),
                name: "Personal"
            ),
            AccountDto(
                accountUid: UUID().uuidString,
                accountType: AccountType.ADDITIONAL.toString(),
                defaultCategory: UUID().uuidString,
                currency: CurrencyType.EUR.toString(),
                createdAt: dateFormatter.string(from: Date()),
                name: "Additional"
            ),
        ])
        
        let expected = MappingErrors.invalidUUIDFormat
        
        // When, Then and Verify
        XCTAssertThrowsError(
            try AccountHolderMapper.toDomain(
                accountHolderDto: accountHolderDto,
                individualDto: individualDto,
                accountsDto: accountsResponseDto,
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
        
        let accountsResponseDto = AccountsResponseDto(accounts: [
            AccountDto(
                accountUid: UUID().uuidString,
                accountType: AccountType.PRIMARY.toString(),
                defaultCategory: UUID().uuidString,
                currency: CurrencyType.GBP.toString(),
                createdAt: dateFormatter.string(from: Date()),
                name: "Personal"
            ),
            AccountDto(
                accountUid: UUID().uuidString,
                accountType: AccountType.ADDITIONAL.toString(),
                defaultCategory: UUID().uuidString,
                currency: CurrencyType.EUR.toString(),
                createdAt: dateFormatter.string(from: Date()),
                name: "Additional"
            ),
        ])
        
        let expected = MappingErrors.invalidUUIDFormat
        
        // When, Then and Verify
        XCTAssertThrowsError(
            try AccountHolderMapper.toDomain(
                accountHolderDto: accountHolderDto,
                individualDto: individualDto,
                accountsDto: accountsResponseDto,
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
        
        let accountsResponseDto = AccountsResponseDto(accounts: [
            AccountDto(
                accountUid: UUID().uuidString,
                accountType: AccountType.PRIMARY.toString(),
                defaultCategory: UUID().uuidString,
                currency: CurrencyType.GBP.toString(),
                createdAt: dateFormatter.string(from: Date()),
                name: "Personal"
            ),
            AccountDto(
                accountUid: UUID().uuidString,
                accountType: AccountType.ADDITIONAL.toString(),
                defaultCategory: UUID().uuidString,
                currency: CurrencyType.EUR.toString(),
                createdAt: dateFormatter.string(from: Date()),
                name: "Additional"
            ),
        ])
        
        let expected = MappingErrors.invalidEnumType
        
        // When, Then and Verify
        XCTAssertThrowsError(
            try AccountHolderMapper.toDomain(
                accountHolderDto: accountHolderDto,
                individualDto: individualDto,
                accountsDto: accountsResponseDto,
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
        
        let accountsResponseDto = AccountsResponseDto(accounts: [
            AccountDto(
                accountUid: UUID().uuidString,
                accountType: AccountType.PRIMARY.toString(),
                defaultCategory: UUID().uuidString,
                currency: CurrencyType.GBP.toString(),
                createdAt: dateFormatter.string(from: Date()),
                name: "Personal"
            ),
            AccountDto(
                accountUid: UUID().uuidString,
                accountType: AccountType.ADDITIONAL.toString(),
                defaultCategory: UUID().uuidString,
                currency: CurrencyType.EUR.toString(),
                createdAt: dateFormatter.string(from: Date()),
                name: "Additional"
            ),
        ])
        
        let expected = MappingErrors.invalidEnumType
        
        // When, Then and Verify
        XCTAssertThrowsError(
            try AccountHolderMapper.toDomain(
                accountHolderDto: accountHolderDto,
                individualDto: individualDto,
                accountsDto: accountsResponseDto,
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
        
        let accountsResponseDto = AccountsResponseDto(accounts: [
            AccountDto(
                accountUid: UUID().uuidString,
                accountType: AccountType.PRIMARY.toString(),
                defaultCategory: UUID().uuidString,
                currency: CurrencyType.GBP.toString(),
                createdAt: "2025-08-17T21:00:11.853Z",
                name: "Personal"
            ),
            AccountDto(
                accountUid: UUID().uuidString,
                accountType: AccountType.ADDITIONAL.toString(),
                defaultCategory: UUID().uuidString,
                currency: CurrencyType.EUR.toString(),
                createdAt: "2025-08-17T21:00:11.853Z",
                name: "Additional"
            ),
        ])
        
        let expected = MappingErrors.stringFieldIsNilOrEmpty
        
        // When, Then and Verify
        XCTAssertThrowsError(
            try AccountHolderMapper.toDomain(
                accountHolderDto: accountHolderDto,
                individualDto: individualDto,
                accountsDto: accountsResponseDto,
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
        
        let accountsResponseDto = AccountsResponseDto(accounts: [
            AccountDto(
                accountUid: UUID().uuidString,
                accountType: AccountType.PRIMARY.toString(),
                defaultCategory: UUID().uuidString,
                currency: CurrencyType.GBP.toString(),
                createdAt: "2025-08-17T21:00:11.853Z",
                name: "Personal"
            ),
            AccountDto(
                accountUid: UUID().uuidString,
                accountType: AccountType.ADDITIONAL.toString(),
                defaultCategory: UUID().uuidString,
                currency: CurrencyType.EUR.toString(),
                createdAt: "2025-08-17T21:00:11.853Z",
                name: "Additional"
            ),
        ])
        
        let expected = MappingErrors.stringFieldIsNilOrEmpty
        
        // When, Then and Verify
        XCTAssertThrowsError(
            try AccountHolderMapper.toDomain(
                accountHolderDto: accountHolderDto,
                individualDto: individualDto,
                accountsDto: accountsResponseDto,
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
        
        let accountsResponseDto = AccountsResponseDto(accounts: [
            AccountDto(
                accountUid: UUID().uuidString,
                accountType: AccountType.PRIMARY.toString(),
                defaultCategory: UUID().uuidString,
                currency: CurrencyType.GBP.toString(),
                createdAt: "2025-08-17T21:00:11.853Z",
                name: "Personal"
            ),
            AccountDto(
                accountUid: UUID().uuidString,
                accountType: AccountType.ADDITIONAL.toString(),
                defaultCategory: UUID().uuidString,
                currency: CurrencyType.EUR.toString(),
                createdAt: "2025-08-17T21:00:11.853Z",
                name: "Additional"
            ),
        ])
        
        let expected = MappingErrors.stringFieldIsNilOrEmpty
        
        // When, Then and Verify
        XCTAssertThrowsError(
            try AccountHolderMapper.toDomain(
                accountHolderDto: accountHolderDto,
                individualDto: individualDto,
                accountsDto: accountsResponseDto,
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
        
        let accountsResponseDto = AccountsResponseDto(accounts: [
            AccountDto(
                accountUid: UUID().uuidString,
                accountType: AccountType.PRIMARY.toString(),
                defaultCategory: UUID().uuidString,
                currency: CurrencyType.GBP.toString(),
                createdAt: "2025-08-17T21:00:11.853Z",
                name: "Personal"
            ),
            AccountDto(
                accountUid: UUID().uuidString,
                accountType: AccountType.ADDITIONAL.toString(),
                defaultCategory: UUID().uuidString,
                currency: CurrencyType.EUR.toString(),
                createdAt: "2025-08-17T21:00:11.853Z",
                name: "Additional"
            ),
        ])
        
        let expected = MappingErrors.stringFieldIsNilOrEmpty
        
        // When, Then and Verify
        XCTAssertThrowsError(
            try AccountHolderMapper.toDomain(
                accountHolderDto: accountHolderDto,
                individualDto: individualDto,
                accountsDto: accountsResponseDto,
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
        
        let accountsResponseDto = AccountsResponseDto(accounts: [
            AccountDto(
                accountUid: UUID().uuidString,
                accountType: AccountType.PRIMARY.toString(),
                defaultCategory: UUID().uuidString,
                currency: CurrencyType.GBP.toString(),
                createdAt: "2025-08-17T21:00:11.853Z",
                name: "Personal"
            ),
            AccountDto(
                accountUid: UUID().uuidString,
                accountType: AccountType.ADDITIONAL.toString(),
                defaultCategory: UUID().uuidString,
                currency: CurrencyType.EUR.toString(),
                createdAt: "2025-08-17T21:00:11.853Z",
                name: "Additional"
            ),
        ])
        
        let expected = MappingErrors.stringFieldIsNilOrEmpty
        
        // When, Then and Verify
        XCTAssertThrowsError(
            try AccountHolderMapper.toDomain(
                accountHolderDto: accountHolderDto,
                individualDto: individualDto,
                accountsDto: accountsResponseDto,
            )
        ) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    // Persistence Store Object to Domain Object
    
        // Valid Params
    
    func test_PersistenceStoreToDomain_givenValidParams_whenSuccessfullyMapping_thenReturnsExpectedDomainObject() throws {
        // Setup
        let psoAccounts = List<RealmAccount>()
        
        psoAccounts.append(
            RealmAccount(
                uuid: UUID(),
                accountType: AccountType.PRIMARY.rawValue,
                defaultCategory: UUID(),
                currencyType: CurrencyType.GBP.rawValue,
                createdAt: isoDateFormatter.date(from: "2025-08-17T21:00:11.853Z")!,
                name: "Personal",
                currentlySelected: true
            )
        )
        psoAccounts.append(
            RealmAccount(
                uuid: UUID(),
                accountType: AccountType.ADDITIONAL.rawValue,
                defaultCategory: UUID(),
                currencyType: CurrencyType.EUR.rawValue,
                createdAt: isoDateFormatter.date(from: "2025-08-17T21:00:11.853Z")!,
                name: "Additional",
                currentlySelected: true
            )
        )
        
        let pso = RealmAccountHolder(
            uuid: UUID(),
            title: "Mr",
            firstName: "Joe",
            lastName: "Bloggs",
            dateOfBirth: dateFormatter.date(from: "1980-01-01")!,
            email: "joe.bloggs@example.com",
            phone: "07900000001",
            accountType: AccountHolderType.INDIVIDUAL.rawValue,
            accounts: psoAccounts,
        )
        
        var accounts: [Account] = []
        
        for account in psoAccounts {
            accounts.append(Account(
                accountUid: account.uuid,
                accountType: AccountType(rawValue: account.accountType)!,
                defaultCategory: account.defaultCategory,
                currency: CurrencyType(rawValue: account.currencyType)!,
                createdAt: account.createdAt,
                name: account.name,
            ))
        }
        
        let expected = AccountHolder(
            uuid: pso.uuid,
            title: pso.title,
            firstName: pso.firstName,
            lastName: pso.lastName,
            dateOfBirth: pso.dateOfBirth,
            email: pso.email,
            phone: pso.phone,
            accountType: AccountHolderType.INDIVIDUAL,
            accounts: accounts,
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
            accounts: List<RealmAccount>()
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
            accounts: List<RealmAccount>()
        )
        
        let expected = MappingErrors.invalidEnumType
        
        // When, Then and Verify
        XCTAssertThrowsError(try AccountHolderMapper.toDomain(object: pso)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    // Domain to Persistence Store Object
    
    func test_domainToPersistenceStore_givenValidData_whenSuccessfullyMapping_thenReturnsExpectedObject() {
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
            accounts: [
                Account(
                    accountUid: UUID(),
                    accountType: AccountType.PRIMARY,
                    defaultCategory: UUID(),
                    currency: CurrencyType.GBP,
                    createdAt: date,
                    name: "Personal",
                    currentlySelected: true
                ),
                Account(
                    accountUid: UUID(),
                    accountType: AccountType.ADDITIONAL,
                    defaultCategory: UUID(),
                    currency: CurrencyType.EUR,
                    createdAt: date,
                    name: "Additional",
                    currentlySelected: false
                )
            ]
        )
        
        let psoAccounts = List<RealmAccount>()
        
        for account in domain.accounts {
            psoAccounts.append(
                RealmAccount(
                    uuid: account.accountUid,
                    accountType: account.accountType.rawValue,
                    defaultCategory: account.defaultCategory,
                    currencyType: account.currency.rawValue,
                    createdAt: account.createdAt,
                    name: account.name,
                    currentlySelected: account.currentlySelected,
                )
            )
        }
        
        let expected = RealmAccountHolder(
            uuid: domain.uuid,
            title: domain.title,
            firstName: domain.firstName,
            lastName: domain.lastName,
            dateOfBirth: domain.dateOfBirth,
            email: domain.email,
            phone: domain.phone,
            accountType: domain.accountType.rawValue,
            accounts: psoAccounts,
        )
        
        // When
        let actual = AccountHolderMapper.toPersistence(object: domain)
        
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
