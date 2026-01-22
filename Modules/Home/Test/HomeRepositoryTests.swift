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
    private var isoDateFormatter: ISO8601DateFormatter!
    private var mockApiService: MockStarlingBankApiServiceProtocol!
    private var mockPersistenceStore: MockPersistenceStoreProtocol!
    
    override func setUp() {
        dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd"
        isoDateFormatter = ISO8601DateFormatter()
        isoDateFormatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        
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
    
// MARK: - Fetch Account Holder Tests
    
    func test_givenObjectProvidedByPersistenceStore_whenFetchingAccountHolder_thenObjectIsCorrectlyMappedAndReturned() async throws {
        // Setup
        let expected = AccountHolder(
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
                createdAt: isoDateFormatter.date(from: "2025-08-17T21:00:11.853Z")!,
                name: "Primary",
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
            ),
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
            account: RealmAccount(
                uuid: expected.account.accountUid,
                accountType: expected.accountType.rawValue,
                defaultCategory: expected.account.defaultCategory,
                currencyType: expected.account.currency.rawValue,
                createdAt: expected.account.createdAt,
                name: expected.account.name,
                feed: List<RealmFeedItem>(),
                balance: BalanceMapper.toPersistence(from: expected.account.balance),
                savingsGoal: nil,
            )
        )
        
        stub(mockPersistenceStore) { stub in
            when(stub.fetch(any(RealmAccountHolder.Type.self), filter: isNil())).thenReturn([pso])
        }
        
        // When and then
        let actual = try await sut.fetchAccountHolder()
        
        XCTAssertEqual(actual, expected)
    }
    
    func test_givenEmptyObjectProvidedByPersistenceStore_whenFetchingAccountHolder_thenQueriedMappedAndReturned() async throws {
        // Setup
        let individualDto = IndividualDto(
            title: "Mr",
            firstName: "Joe",
            lastName: "Bloggs",
            dateOfBirth: "1980-01-01",
            email: "joe.bloggs@example.com",
            phone: "07900000001",
        )

        let accountsResponseDto = AccountsResponseDto(
            accounts: [
                AccountDto(
                    accountUid: UUID().uuidString,
                    accountType: AccountType.PRIMARY.toString(),
                    defaultCategory: UUID().uuidString,
                    currency: CurrencyType.GBP.toString(),
                    createdAt: "2025-08-17T21:00:11.853Z",
                    name: "Primary",
                ),
            ]
        )

        let accountHolderDto = AccountHolderDto(
            accountHolderUid: UUID().uuidString,
            accountHolderType: AccountHolderType.INDIVIDUAL.toString()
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

        let expected = AccountHolder(
            uuid: UUID(uuidString: accountHolderDto.accountHolderUid)!,
            title: individualDto.title,
            firstName: individualDto.firstName,
            lastName: individualDto.lastName,
            dateOfBirth: dateFormatter.date(from: individualDto.dateOfBirth)!,
            email: individualDto.email,
            phone: individualDto.phone,
            accountType: AccountHolderType.from(string: accountHolderDto.accountHolderType)!,
            account: Account(
                accountUid: UUID(uuidString: accountsResponseDto.accounts.first!.accountUid)!,
                accountType: AccountType.from(string: accountsResponseDto.accounts.first!.accountType)!,
                defaultCategory: UUID(uuidString: accountsResponseDto.accounts.first!.defaultCategory)!,
                currency: CurrencyType.from(string: accountsResponseDto.accounts.first!.currency)!,
                createdAt: isoDateFormatter.date(from: accountsResponseDto.accounts.first!.createdAt)!,
                name: accountsResponseDto.accounts.first!.name,
                feed: [],
                balance: try BalanceMapper.toDomain(from: balanceDto),
                savingsGoal: nil,
            ),
        )
        
        stub(mockPersistenceStore) { stub in
            when(stub.fetch(any(RealmAccountHolder.Type.self), filter: isNil() as ParameterMatcher<NSPredicate?>).thenReturn([]))
            when(stub.save(any(RealmAccountHolder.self))).thenDoNothing()
        }
        
        stub(mockApiService) { stub in
            when(stub.fetchAccountHolder()).thenReturn(accountHolderDto)
            when(stub.fetchIndividual()).thenReturn(individualDto)
            when(stub.fetchAccounts()).thenReturn(accountsResponseDto)
            when(stub.fetchSettledTransactionsBetween(accountUid: any(), minDate: any(), maxDate: any())).thenReturn(feedResponseDto)
            when(stub.fetchBalance(accountUid: any())).thenReturn(balanceDto)
        }
        
        // When
        let actual = try await sut.fetchAccountHolder()
        
        // Then and verify
        XCTAssertEqual(expected, actual)
    }
    
    func test_givenPersistenceStoreThrowsMigrationRequiredError_whenFetchingAccountHolder_thenParsingErrorThrown() async throws {
        // Setup
        let expected = RepositoryErrors.parsingError
        
        stub(mockPersistenceStore) { stub in
            when(stub.fetch(any(RealmAccountHolder.Type.self), filter: isNil() as ParameterMatcher<NSPredicate?>)).thenThrow(PersistenceError.migrationRequired)
        }
        
        // When
        do {
            let _ = try await sut.fetchAccountHolder()
            XCTFail("Expected to fail, got succeed")
        } catch let error as RepositoryErrors {
            // Then and verify
            XCTAssertEqual(error, expected)
        }
    }
    
    func test_givenPersistenceStoreThrowsMisMatchedThreadError_whenFetchingAccountHolder_thenInvalidAccessTokenRepositoryErrorThrown() async throws {
        // Setup
        let expected = RepositoryErrors.internalError
        
        stub(mockPersistenceStore) { stub in
            when(stub.fetch(any(RealmAccountHolder.Type.self), filter: isNil() as ParameterMatcher<NSPredicate?>)).thenThrow(PersistenceError.threadMismatch)
        }
        
        // When
        do {
            let _ = try await sut.fetchAccountHolder()
            XCTFail("Expected to fail, got succeed")
        } catch let error as RepositoryErrors {
            // Then and verify
            XCTAssertEqual(error, expected)
        }
    }
    
    func test_givenApiServiceThrowsUnauthorisedError_whenFetchingAccountHolder_thenInvalidAccessTokenRepositoryErrorThrown() async throws {
        // Setup
        let expected = RepositoryErrors.invalidAccessTokenError
        
        stub(mockPersistenceStore) { stub in
            when(stub.fetch(any(RealmAccountHolder.Type.self), filter: isNil() as ParameterMatcher<NSPredicate?>)).thenThrow(ApiErrors.unauthorised)
        }
        
        // When
        do {
            let _ = try await sut.fetchAccountHolder()
            XCTFail("Expected to fail, got succeed")
        } catch let error as RepositoryErrors {
            // Then and verify
            XCTAssertEqual(error, expected)
        }
    }

    func test_givenApiServiceThrowsNotFoundError_whenFetchingAccountHolder_thenMissingAccountInformationRepositoryErrorThrown() async throws {
        // Setup
        let expected = RepositoryErrors.missingAccountInformationError
        
        stub(mockPersistenceStore) { stub in
            when(stub.fetch(any(RealmAccountHolder.Type.self), filter: isNil() as ParameterMatcher<NSPredicate?>)).thenThrow(ApiErrors.notFound)
        }
        
        // When
        do {
            let _ = try await sut.fetchAccountHolder()
            XCTFail("Expected to fail, got succeed")
        } catch let error as RepositoryErrors {
            // Then and verify
            XCTAssertEqual(error, expected)
        }
    }
    
    func test_givenApiServiceThrowsInternalServerError_whenFetchingAccountHolder_thenInternalErrorRepositoryErrorThrown() async throws {
        // Setup
        let expected = RepositoryErrors.internalError
        
        stub(mockPersistenceStore) { stub in
            when(stub.fetch(any(RealmAccountHolder.Type.self), filter: isNil() as ParameterMatcher<NSPredicate?>)).thenThrow(ApiErrors.internalServerError)
        }
        
        // When
        do {
            let _ = try await sut.fetchAccountHolder()
            XCTFail("Expected to fail, got succeed")
        } catch let error as RepositoryErrors {
            // Then and verify
            XCTAssertEqual(error, expected)
        }
    }
    
    func test_givenApiServiceThrowsUnknownStatusCode_whenFetchingAccountHolder_thenInternalErrorRepositoryErrorThrown() async throws {
        // Setup
        let expected = RepositoryErrors.internalError
        
        stub(mockPersistenceStore) { stub in
            when(stub.fetch(any(RealmAccountHolder.Type.self), filter: isNil() as ParameterMatcher<NSPredicate?>)).thenThrow(ApiErrors.unknownStatusCode(999))
        }
        
        // When
        do {
            let _ = try await sut.fetchAccountHolder()
            XCTFail("Expected to fail, got succeed")
        } catch let error as RepositoryErrors {
            // Then and verify
            XCTAssertEqual(error, expected)
        }
    }
    
// MARK: - Fetch Settled Transactions Between Tests
    
    func test_givenValidParams_whenFetchingSettledTransactionsBetween_thenCorrectTransactionsReturnedAndSaved() async throws {
        // Setup
        let psoAccountHolder = RealmAccountHolder(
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
                accountType: AccountType.PRIMARY.rawValue,
                defaultCategory: UUID(),
                currencyType: CurrencyType.GBP.rawValue,
                createdAt: isoDateFormatter.date(from: "2025-08-17T21:00:11.853Z")!,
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
                savingsGoal: nil,
            )
        )

        let feedResponseDto = FeedResponseDto(
            feedItems: [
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
                    retryAllocationUntilTime: nil,
                    source: SourceType.MASTER_CARD.toString(),
                    sourceSubType: nil,
                    status: StatusType.SETTLED.toString(),
                    transactingApplicationUserUid: nil,
                    counterPartyType: CounterPartyType.MERCHANT.toString(),
                    counterPartyName: "Sainsbury's Croydon",
                    counterPartySubEntityUid: nil,
                    counterPartySubEntityName: nil,
                    counterPartySubEntityIdentifier: nil,
                    counterPartySubEntitySubIdentifier: nil,
                    exchangeRate: nil,
                    totalFees: nil,
                    totalFeeAmount: nil,
                    reference: "Test",
                    country: CountryType.GB.toString(),
                    spendingCategory: SpendingCategoryType.OTHER.toString(),
                    userNote: nil,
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
                    retryAllocationUntilTime: nil,
                    source: SourceType.MASTER_CARD.toString(),
                    sourceSubType: nil,
                    status: StatusType.SETTLED.toString(),
                    transactingApplicationUserUid: nil,
                    counterPartyType: CounterPartyType.MERCHANT.toString(),
                    counterPartyName: "Sainsbury's Newport",
                    counterPartySubEntityUid: nil,
                    counterPartySubEntityName: nil,
                    counterPartySubEntityIdentifier: nil,
                    counterPartySubEntitySubIdentifier: nil,
                    exchangeRate: nil,
                    totalFees: nil,
                    totalFeeAmount: nil,
                    reference: "Test",
                    country: CountryType.GB.toString(),
                    spendingCategory: SpendingCategoryType.OTHER.toString(),
                    userNote: nil,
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
                    retryAllocationUntilTime: nil,
                    source: SourceType.MASTER_CARD.toString(),
                    sourceSubType: nil,
                    status: StatusType.SETTLED.toString(),
                    transactingApplicationUserUid: nil,
                    counterPartyType: CounterPartyType.MERCHANT.toString(),
                    counterPartyName: "Asda Cardiff",
                    counterPartySubEntityUid: nil,
                    counterPartySubEntityName: nil,
                    counterPartySubEntityIdentifier: nil,
                    counterPartySubEntitySubIdentifier: nil,
                    exchangeRate: nil,
                    totalFees: nil,
                    totalFeeAmount: nil,
                    reference: "Test",
                    country: CountryType.GB.toString(),
                    spendingCategory: SpendingCategoryType.OTHER.toString(),
                    userNote: nil,
                    roundUp: nil,
                    hasAttachment: false,
                    hasReceipt: false,
                    batchPaymentDetails: nil
                )
            ]
        )
        
        stub(mockPersistenceStore) { stub in
            when(stub.fetch(any(RealmAccountHolder.Type.self), filter: isNil() as ParameterMatcher<NSPredicate?>)).thenReturn([psoAccountHolder])
            when(stub.deleteAll(any(RealmFeedItem.Type.self))).thenDoNothing()
            when(stub.save(any((RealmFeedItem).self))).thenDoNothing()
        }
        
        stub(mockApiService) { stub in
            when(stub.fetchSettledTransactionsBetween(accountUid: any(), minDate: any(), maxDate: any())).thenReturn(feedResponseDto)
        }
        
        let expected = try FeedItemMapper.toDomain(from: feedResponseDto.feedItems)
        
        // Given, When
        let actual = try await sut.fetchSettledTransactionsBetween(minDate: Date(), maxDate: Date())
        
        // Then and verify
        XCTAssertEqual(actual, expected)
    }
    
    func test_givenPersistenceErrorThreadMismatch_whenFetchingSettledTransactionsBetween_thenInternalErrorRepositoryErrorsReturned() async throws {
        // Setup
        let expected = RepositoryErrors.internalError
        
        stub(mockPersistenceStore) { stub in
            when(stub.fetch(any(RealmAccountHolder.Type.self), filter: isNil() as ParameterMatcher<NSPredicate?>)).thenThrow(PersistenceError.threadMismatch)
        }
        
        // When, then and verify
        do {
            let _ = try await sut.fetchSettledTransactionsBetween(minDate: Date(), maxDate: Date())
            XCTFail("Expected to fail but got success.")
        } catch let actual as RepositoryErrors {
            XCTAssertEqual(actual, expected)
        }
    }
    
    func test_givenPersistenceErrorMigrationRequired_whenFetchingSettledTransactionsBetween_thenParsingErrorRepositoryErrorsReturned() async throws {
        // Setup
        let expected = RepositoryErrors.parsingError
        
        stub(mockPersistenceStore) { stub in
            when(stub.fetch(any(RealmAccountHolder.Type.self), filter: isNil() as ParameterMatcher<NSPredicate?>)).thenThrow(PersistenceError.migrationRequired)
        }
        
        // When, then and verify
        do {
            let _ = try await sut.fetchSettledTransactionsBetween(minDate: Date(), maxDate: Date())
            XCTFail("Expected to fail but got success.")
        } catch let actual as RepositoryErrors {
            XCTAssertEqual(actual, expected)
        }
    }
    
    func test_givenApiErrorUnauthorised_whenFetchingSettledTransactionsBetween_thenInvalidAccessTokenErrorThrown() async throws {
        // Setup
        let expected = RepositoryErrors.invalidAccessTokenError
        
        let psoAccountHolder = RealmAccountHolder(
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
                accountType: AccountType.PRIMARY.rawValue,
                defaultCategory: UUID(),
                currencyType: CurrencyType.GBP.rawValue,
                createdAt: isoDateFormatter.date(from: "2025-08-17T21:00:11.853Z")!,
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
                savingsGoal: nil,
            )
        )
        
        stub(mockPersistenceStore) { stub in
            when(stub.fetch(any(RealmAccountHolder.Type.self), filter: isNil() as ParameterMatcher<NSPredicate?>)).thenReturn([psoAccountHolder])
            when(stub.deleteAll(any(RealmFeedItem.Type.self))).thenDoNothing()
            when(stub.save(any(RealmFeedItem.self))).thenDoNothing()
        }
        
        stub(mockApiService) { stub in
            when(stub.fetchSettledTransactionsBetween(accountUid: any(), minDate: any(), maxDate: any())).thenThrow(ApiErrors.unauthorised)
        }
        
        // When, then and verify
        do {
            let _ = try await sut.fetchSettledTransactionsBetween(minDate: Date(), maxDate: Date())
            XCTFail("Expected to fail but got success instead")
        } catch let actual as RepositoryErrors {
            XCTAssertEqual(actual, expected)
        }
    }
    
    func test_givenApiErrorNotFound_whenFetchingSettledTransactionsBetween_thenEmptyFeedItemArrayReturned() async throws {
        // Setup
        let expected: [FeedItem] = []
        
        let psoAccountHolder = RealmAccountHolder(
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
                accountType: AccountType.PRIMARY.rawValue,
                defaultCategory: UUID(),
                currencyType: CurrencyType.GBP.rawValue,
                createdAt: isoDateFormatter.date(from: "2025-08-17T21:00:11.853Z")!,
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
                savingsGoal: nil,
            )
        )
        
        stub(mockPersistenceStore) { stub in
            when(stub.fetch(any(RealmAccountHolder.Type.self), filter: isNil() as ParameterMatcher<NSPredicate?>)).thenReturn([psoAccountHolder])
            when(stub.deleteAll(any(RealmFeedItem.Type.self))).thenDoNothing()
            when(stub.save(any(RealmFeedItem.self))).thenDoNothing()
        }
        
        stub(mockApiService) { stub in
            when(stub.fetchSettledTransactionsBetween(accountUid: any(), minDate: any(), maxDate: any())).thenReturn(FeedResponseDto(feedItems: []))
        }
        
        // When, then and verify
        let actual = try await sut.fetchSettledTransactionsBetween(minDate: Date(), maxDate: Date())
        
        XCTAssertEqual(actual, expected)
    }
    
    func test_givenMappingError_whenFetchingSettledTransactionsBetween_thenEmptyFeedItemArrayReturned() async throws {
        // Setup
        let expected = RepositoryErrors.parsingError
        
        let psoAccountHolder = RealmAccountHolder(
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
                accountType: AccountType.PRIMARY.rawValue,
                defaultCategory: UUID(),
                currencyType: CurrencyType.GBP.rawValue,
                createdAt: isoDateFormatter.date(from: "2025-08-17T21:00:11.853Z")!,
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
                savingsGoal: nil,
            )
        )
        
        stub(mockPersistenceStore) { stub in
            when(stub.fetch(any(RealmAccountHolder.Type.self), filter: isNil() as ParameterMatcher<NSPredicate?>)).thenReturn([psoAccountHolder])
            when(stub.deleteAll(any(RealmFeedItem.Type.self))).thenDoNothing()
            when(stub.save(any(RealmFeedItem.self))).thenDoNothing()
        }
        
        stub(mockApiService) { stub in
            when(stub.fetchSettledTransactionsBetween(accountUid: any(), minDate: any(), maxDate: any())).thenReturn(FeedResponseDto(feedItems: [
                FeedItemDto(
                    feedItemUid: UUID().uuidString,
                    categoryUid: UUID().uuidString,
                    amount: CurrencyAndAmountDto(
                        currency: "CurrencyType.GBP.toString()",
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
                    retryAllocationUntilTime: nil,
                    source: SourceType.MASTER_CARD.toString(),
                    sourceSubType: nil,
                    status: StatusType.SETTLED.toString(),
                    transactingApplicationUserUid: nil,
                    counterPartyType: CounterPartyType.MERCHANT.toString(),
                    counterPartyName: "Sainsbury's Croydon",
                    counterPartySubEntityUid: nil,
                    counterPartySubEntityName: nil,
                    counterPartySubEntityIdentifier: nil,
                    counterPartySubEntitySubIdentifier: nil,
                    exchangeRate: nil,
                    totalFees: nil,
                    totalFeeAmount: nil,
                    reference: "Test",
                    country: CountryType.GB.toString(),
                    spendingCategory: SpendingCategoryType.OTHER.toString(),
                    userNote: nil,
                    roundUp: nil,
                    hasAttachment: false,
                    hasReceipt: false,
                    batchPaymentDetails: nil
                ),
            ]))
        }
        
        // When, then and verify
        do {
            let _ = try await sut.fetchSettledTransactionsBetween(minDate: Date(), maxDate: Date())
            XCTFail("Expected to fail but got success instead")
        } catch let actual as RepositoryErrors {
            XCTAssertEqual(actual, expected)
        }
    }
    
// MARK: - Fetch Savings Goal Tests
    
    func test_givenSavingsGoalExistsInPersistenceStore_whenFetchingSavingsGoal_thenGoalIsMappedAndReturned() async throws {
        // Setup
        let pso = RealmSavingsGoal(
            uuid: UUID(),
            name: "Test Savings Goal",
            target: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400,
            ),
            totalSaved: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400,
            ),
            savedPercentage: 50,
            state: StateType.ACTIVE.rawValue,
        )
        
        let expected = try SavingsGoalMapper.toDomain(from: pso)
        
        stub(mockPersistenceStore) { stub in
            when(stub.fetch(any(RealmSavingsGoal.Type.self), filter: isNil() as ParameterMatcher<NSPredicate?>)).thenReturn([pso])
        }
        
        // When
        let actual = try await sut.fetchSavingsGoal()
        
        // Then and verify
        XCTAssertEqual(actual, expected)
    }
    
    func test_givenSavingsGoalDoesNotExistInPersistenceStore_whenFetchingSavingsGoal_thenApiQueriedMappedAndReturned() async throws {
        // Setup
        let pso: [RealmSavingsGoal] = []
        
        let psoAccountHolder = RealmAccountHolder(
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
                accountType: AccountType.PRIMARY.rawValue,
                defaultCategory: UUID(),
                currencyType: CurrencyType.GBP.rawValue,
                createdAt: isoDateFormatter.date(from: "2025-08-17T21:00:11.853Z")!,
                name: "",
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
                    ),
                ),
                savingsGoal: nil
            )
        )
        
        let savingsGoalResponseDto = SavingsGoalResponseDto(savingsGoalList: [
            SavingsGoalDto(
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
                savedPercentage: 75,
                state: StateType.ACTIVE.toString()
            )
        ])
        
        stub(mockPersistenceStore) { stub in
            when(stub.fetch(any(RealmSavingsGoal.Type.self), filter: isNil() as ParameterMatcher<NSPredicate?>)).thenReturn(pso)
            when(stub.fetch(any(RealmAccountHolder.Type.self), filter: isNil() as ParameterMatcher<NSPredicate?>)).thenReturn([psoAccountHolder])
        }
        
        stub(mockApiService) { stub in
            when(stub.fetchSavingsGoals(accountUid: any())).thenReturn(savingsGoalResponseDto)
        }
        
        let expected = try SavingsGoalMapper.toDomain(from: savingsGoalResponseDto.savingsGoalList.first!)
        
        // When
        let actual = try await sut.fetchSavingsGoal()
        
        // Then and verify
        XCTAssertEqual(actual, expected)
    }
    
    func test_givenSavingsGoalDoesNotExist_whenFetchingSavingsGoal_thenMissingAccountInformationRepositoryErrorThrown() async throws {
        // Setup
        let pso: [RealmSavingsGoal] = []
        
        let savingsGoalResponseDto = SavingsGoalResponseDto(savingsGoalList: [])
        
        let psoAccountHolder = RealmAccountHolder(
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
                accountType: AccountType.PRIMARY.rawValue,
                defaultCategory: UUID(),
                currencyType: CurrencyType.GBP.rawValue,
                createdAt: isoDateFormatter.date(from: "2025-08-17T21:00:11.853Z")!,
                name: "",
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
                    ),
                ),
                savingsGoal: nil
            )
        )
        
        stub(mockPersistenceStore) { stub in
            stub.fetch(any(RealmSavingsGoal.Type.self), filter: isNil() as ParameterMatcher<NSPredicate?>).thenReturn(pso)
            stub.fetch(any(RealmAccountHolder.Type.self), filter: isNil() as ParameterMatcher<NSPredicate?>).thenReturn([psoAccountHolder])
        }
        
        stub(mockApiService) { stub in
            stub.fetchSavingsGoals(accountUid: any()).thenReturn(savingsGoalResponseDto)
        }
        
        let expected = RepositoryErrors.missingAccountInformationError
        
        // When, then and verify
        do {
            let _ = try await sut.fetchSavingsGoal()
            XCTFail("Expected to fail, got success instead")
        } catch let actual as RepositoryErrors {
            XCTAssertEqual(actual, expected)
        }
    }
    
// MARK: - Send to Savings Goal

    func test_givenValidParams_whenSendingToSavingsGoal_thenExpectSuccess() async throws {
        // Setup
        let psoAccountHolder = RealmAccountHolder(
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
                accountType: AccountType.PRIMARY.rawValue,
                defaultCategory: UUID(),
                currencyType: CurrencyType.GBP.rawValue,
                createdAt: isoDateFormatter.date(from: "2025-08-17T21:00:11.853Z")!,
                name: "",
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
                    ),
                ),
                savingsGoal: nil
            )
        )
        
        let savingsGoalDto = SavingsGoalDto(
            savingsGoalUid: UUID().uuidString,
            name: "Test Savings Goal",
            target: nil,
            totalSaved: CurrencyAndAmountDto(currency: CurrencyType.GBP.toString(), minorUnits: 0),
            savedPercentage: 0,
            state: StateType.ACTIVE.toString(),
        )
        
        let expected = true
        
        stub(mockPersistenceStore) { stub in
            when(stub.fetch(any(RealmAccountHolder.Type.self), filter: isNil() as ParameterMatcher<NSPredicate?>)).thenReturn([psoAccountHolder])
            when(stub.fetch(any(RealmSavingsGoal.Type.self), filter: isNil() as ParameterMatcher<NSPredicate?>)).thenReturn([])
        }
        
        stub(mockApiService) { stub in
            when(stub.fetchSavingsGoals(accountUid: any())).thenReturn(SavingsGoalResponseDto(savingsGoalList: [savingsGoalDto]))
            when(stub.sendToSavingsGoal(accountUid: any(), savingsGoalUid: any(), transferUid: any(), using: any(TopUpRequestDto.self))).thenReturn(
                SavingsGoalTransferResponseDto(transferUid: UUID().uuidString, success: true)
            )
        }
        
        // When
        let actual = try await sut.sendToSavingsGoal(amount: CurrencyAndAmount(currency: CurrencyType.GBP, minorUnits: 100))
        
        // Then and Verify
        XCTAssertEqual(actual, expected)
    }
}
