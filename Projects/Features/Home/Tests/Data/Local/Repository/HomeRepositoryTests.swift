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
                balance: BalanceMapper.toPersistence(from: expected.account.balance)
            )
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
    
    func test_fetchAccountHolder_whenPersistenceStoreReturnsEmpty_thenApiQueriedAndMappedObjectReturned() async throws {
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
            ),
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
            
            when(stub.fetchAccounts(completion: any())).then { completion in
                completion(.success(accountsResponseDto))
            }
            
            when(
                stub.fetchFeed(
                    accountUid: any(),
                    categoryUid: any(),
                    changesSince: any(),
                    completion: any()
                )
            ).then { _, _, _, completion in
                completion(.success(feedResponseDto))
            }
            
            when(
                stub.fetchSettledTransactionsBetween(
                    accountUid: any(),
                    minDate: any(),
                    maxDate: any(),
                    completion: any()
                ).then { _, _, _, completion in
                    completion(.success(feedResponseDto))
                }
            )
            
            when(stub.fetchBalance(accountUid: any(), completion: any())).then { _, completion in
                completion(.success(balanceDto)) 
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
    
// MARK: - Fetch Settled Transactions Between Tests
    
    // TODO: given valid params, when fetching settled transactions between, then correct transactions returned and saved.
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
                )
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
            when(stub.fetch(any(RealmAccountHolder.Type.self), filter: isNil() as ParameterMatcher<NSPredicate?>).thenReturn([psoAccountHolder]))
            when(stub.deleteAll(any(RealmFeedItem.Type.self))).thenDoNothing()
            when(stub.save(any(RealmFeedItem.self))).thenDoNothing()
        }
        
        stub(mockApiService) { stub in
            when(
                stub.fetchSettledTransactionsBetween(
                    accountUid: any(),
                    minDate: any(),
                    maxDate: any(),
                    completion: any()
                ).then { _, _, _, completion in
                    completion(.success(feedResponseDto))
                }
            )
        }
        
        let expected = try FeedItemMapper.toDomain(from: feedResponseDto.feedItems)
        
        // Given, When, Then and Verify
        await sut.fetchSettledTransactionsBetween(
            minDate: Date(),
            maxDate: Date(),
        ) { result in
            switch result {
                case .success(let actual):
                    XCTAssertEqual(actual, expected)
                case .failure(let error):
                    XCTFail("Expected to succeed but it failed: \(error)")
            }
        }
    }
    
    func test_givenPersistenceErrorThreadMismatch_whenFetchingSettledTransactionsBetween_thenInternalErrorRepositoryErrorsReturned() async {
        // Setup
        let expected = RepositoryErrors.internalError
        
        stub(mockPersistenceStore!) { stub in
            when(stub.fetch(any(RealmAccountHolder.Type.self), filter: isNil() as ParameterMatcher<NSPredicate?>).thenThrow(PersistenceError.threadMismatch))
        }
        
        // When, Then and Verify
        await sut.fetchSettledTransactionsBetween(minDate: Date(), maxDate: Date()) { result in
            switch result {
                case .success(_):
                    XCTFail("Expected failure. Got success.")
                case .failure(let actual):
                    XCTAssertEqual(actual, expected)
            }
        }
    }
    
    func test_givenPersistenceErrorMigrationRequired_whenFetchingSettledTransactionsBetween_thenParsingErrorRepositoryErrorsReturned() async {
        // Setup
        let expected = RepositoryErrors.parsingError
        
        stub(mockPersistenceStore!) { stub in
            when(stub.fetch(any(RealmAccountHolder.Type.self), filter: isNil() as ParameterMatcher<NSPredicate?>).thenThrow(PersistenceError.migrationRequired))
        }
        
        // When, Then and Verify
        await sut.fetchSettledTransactionsBetween(minDate: Date(), maxDate: Date()) { result in
            switch result {
                case .success(_):
                    XCTFail("Expected failure. Got success.")
                case .failure(let actual):
                    XCTAssertEqual(actual, expected)
            }
        }
    }
    
    func test_givenApiErrorUnauthorised_whenFetchingSettledTransactionsBetween_thenEmptyFeedItemArrayReturned() async {
        // Setup
        let expected: [FeedItem] = []
        
        stub(mockPersistenceStore!) { stub in
            when(stub.fetch(any(RealmAccountHolder.Type.self), filter: isNil() as ParameterMatcher<NSPredicate?>).thenReturn([]))
            when(stub.deleteAll(any(RealmFeedItem.Type.self))).thenDoNothing()
            when(stub.save(any(RealmFeedItem.self))).thenDoNothing()
        }
        
        stub(mockApiService!) { stub in
            when(stub.fetchSettledTransactionsBetween(accountUid: any(), minDate: any(), maxDate: any(), completion: any())).then { _, _, _, completion in
                completion(.failure(ApiErrors.unauthorised))
            }
        }
        
        // When, Then and Verify
        await sut.fetchSettledTransactionsBetween(minDate: Date(), maxDate: Date()) { result in
            switch result {
                case .success(let actual):
                    XCTAssertEqual(actual, expected)
                case .failure(_):
                    XCTFail("Expected failure. Got success.")
            }
        }
    }
    
    func givenApiErrorNotFound_whenFetchingSettledTransactionsBetween_thenEmptyFeedItemArrayReturned() async {
        // Setup
        let expected: [FeedItem] = []
        
        stub(mockPersistenceStore!) { stub in
            when(stub.fetch(any(RealmAccountHolder.Type.self), filter: isNil() as ParameterMatcher<NSPredicate?>).thenReturn([]))
            when(stub.deleteAll(any(RealmFeedItem.Type.self))).thenDoNothing()
            when(stub.save(any(RealmFeedItem.self))).thenDoNothing()
        }
        
        stub(mockApiService!) { stub in
            when(stub.fetchSettledTransactionsBetween(accountUid: any(), minDate: any(), maxDate: any(), completion: any())).then { _, _, _, completion in
                completion(.failure(ApiErrors.notFound))
            }
        }
        
        // When, Then and Verify
        await sut.fetchSettledTransactionsBetween(minDate: Date(), maxDate: Date()) { result in
            switch result {
                case .success(let actual):
                    XCTAssertEqual(actual, expected)
                case .failure(_):
                    XCTFail("Expected failure. Got success.")
            }
        }
    }
    
    func givenMappingError_whenFetchingSettledTransactionsBetween_thenEmptyFeedItemArrayReturned() async {
        // Setup
        let expected: [FeedItem] = []
        
        stub(mockPersistenceStore!) { stub in
            when(stub.fetch(any(RealmAccountHolder.Type.self), filter: isNil() as ParameterMatcher<NSPredicate?>).thenReturn([]))
            when(stub.deleteAll(any(RealmFeedItem.Type.self))).thenDoNothing()
            when(stub.save(any(RealmFeedItem.self))).thenDoNothing()
        }
        
        stub(mockApiService!) { stub in
            when(stub.fetchSettledTransactionsBetween(accountUid: any(), minDate: any(), maxDate: any(), completion: any())).then { _, _, _, completion in
                completion(.success(FeedResponseDto(feedItems: [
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
                ])))
            }
        }
        
        // When, Then and Verify
        await sut.fetchSettledTransactionsBetween(minDate: Date(), maxDate: Date()) { result in
            switch result {
                case .success(let actual):
                    XCTAssertEqual(actual, expected)
                case .failure(_):
                    XCTFail("Expected failure. Got success.")
            }
        }
    }
}
