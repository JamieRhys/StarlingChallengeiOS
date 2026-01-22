//
//  HomeViewModelTests.swift
//  HomeTests
//
//  Created by Jamie-Rhys Edwards on 20/01/2026.
//

import XCTest
import Cuckoo
import RxCocoa
import RxSwift
import Core
@testable import Home

final class HomeViewModelTests: XCTestCase {
// MARK: - Setup and Teardown
    
    private var sut: HomeViewModel!
    private var mockRepository: MockHomeRepositoryProtocol!
    private var disposeBag: DisposeBag!
    private var dateFormatter: DateFormatter!
    private var isoDateFormatter: ISO8601DateFormatter!
    
    override func setUp() {
        super.setUp()
        disposeBag = DisposeBag()
        mockRepository = MockHomeRepositoryProtocol()
        dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd"
        isoDateFormatter = ISO8601DateFormatter()
        isoDateFormatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
    }
    
// MARK: - Initialisation Tests
    
    @MainActor
    func test_givenRepository_whenInitialising_thenCorrectObservablesAreCreated() async throws {
        // Setup
        let accountHolder = AccountHolder(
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
                createdAt: isoDateFormatter.date(from: "2024-01-01T12:00:00.000Z")!,
                name: "Personal",
                feed: [],
                balance: Balance(
                    clearedBalance: CurrencyAndAmount(
                        currency: CurrencyType.GBP,
                        minorUnits: 400
                    ),
                    effectiveBalance: CurrencyAndAmount(
                        currency: CurrencyType.GBP,
                        minorUnits: 600
                    ),
                    pendingTransactions: CurrencyAndAmount(
                        currency: CurrencyType.GBP,
                        minorUnits: 800
                    )
                ),
                savingsGoal: nil
            )
        )
        
        let expectedShowAlert: AlertDialogType = .none
        let expectedGreeting = "Hello \(accountHolder.firstName)"
        let expectedAccountName = accountHolder.account.name
        let expectedAvailableBalance = accountHolder.account.balance.effectiveBalance.formattedBalance
        let expectedTotalBalance = accountHolder.account.balance.clearedBalance.formattedBalance
        let expectedPendingTransactions: TertiaryBalanceType = .pending(accountHolder.account.balance.pendingTransactions.formattedBalance)
        
        stub(mockRepository) { stub in
            when(stub.fetchAccountHolder()).then { _ in
                return accountHolder
            }
        }
        
        // When
        sut = HomeViewModel(repository: mockRepository)
        
        try await Task.sleep(nanoseconds: 100_000_000) // 0.1s to allow Task to complete
        
        // Then and verify
        sut.showAlert
            .drive(onNext: { actual in
                XCTAssertEqual(actual, expectedShowAlert)
            })
            .disposed(by: disposeBag)
        sut.customerGreeting
            .drive(onNext: { actual in
                XCTAssertEqual(actual, expectedGreeting)
            })
            .disposed(by: disposeBag)
        sut.accountName
            .drive(onNext: { actual in
                XCTAssertEqual(actual, expectedAccountName)
            })
            .disposed(by: disposeBag)
        sut.availableBalance
            .drive(onNext: { actual in
                XCTAssertEqual(actual, expectedAvailableBalance)
            })
            .disposed(by: disposeBag)
        sut.totalBalance
            .drive(onNext: { actual in
                XCTAssertEqual(actual, expectedTotalBalance)
            })
            .disposed(by: disposeBag)
        sut.tertiaryBalance
            .drive(onNext: { actual in
                XCTAssertEqual(actual, expectedPendingTransactions)
            })
            .disposed(by: disposeBag)
    }
    
    @MainActor
    func test_givenTransactionList_whenInitialising_thenTertiaryBalanceCorrectlySet() async throws {
        // Setup
        let accountHolder = AccountHolder(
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
                createdAt: isoDateFormatter.date(from: "2024-01-01T12:00:00.000Z")!,
                name: "Personal",
                feed: [
                    FeedItem(
                        feedItemUid: UUID(),
                        categoryUid: UUID(),
                        amount: CurrencyAndAmount(
                            currency: CurrencyType.GBP,
                            minorUnits: 150,
                        ),
                        sourceAmount: CurrencyAndAmount(
                            currency: CurrencyType.GBP,
                            minorUnits: 150,
                        ),
                        direction: DirectionType.OUT,
                        updatedAt: isoDateFormatter.date(from: "2024-01-01T12:00:00.000Z")!,
                        transactionTime: isoDateFormatter.date(from: "2024-01-01T12:00:00.000Z")!,
                        settlementTime: isoDateFormatter.date(from: "2024-01-01T12:00:00.000Z")!,
                        retryAllocationUntilTime: nil,
                        source: SourceType.MASTER_CARD,
                        sourceSubType: nil,
                        status: StatusType.SETTLED,
                        transactingApplicationUserUid: nil,
                        counterPartyType: CounterPartyType.CUSTOMER,
                        counterPartyName: "Sainsbury's Croydon",
                        counterPartySubEntityUid: nil,
                        counterPartySubEntityName: nil,
                        counterPartySubEntityIdentifier: nil,
                        counterPartySubEntitySubIdentifier: nil,
                        exchangeRate: nil,
                        totalFees: nil,
                        totalFeeAmount: nil,
                        reference: "Test reference",
                        country: CountryType.GB,
                        spendingCategory: SpendingCategoryType.OTHER,
                        userNote: nil,
                        roundUp: nil,
                        hasAttachment: false,
                        hasReceipt: false,
                        batchPaymentDetails: nil
                    )
                ],
                balance: Balance(
                    clearedBalance: CurrencyAndAmount(
                        currency: CurrencyType.GBP,
                        minorUnits: 400
                    ),
                    effectiveBalance: CurrencyAndAmount(
                        currency: CurrencyType.GBP,
                        minorUnits: 600
                    ),
                    pendingTransactions: CurrencyAndAmount(
                        currency: CurrencyType.GBP,
                        minorUnits: 800
                    )
                ),
                savingsGoal: nil
            )
        )
        
        let expected: TertiaryBalanceType = .roundUp("£0.50")
        
        stub(mockRepository) { stub in
            when(stub.fetchAccountHolder()).then { _ in
                return accountHolder
            }
        }
        
        // When
        sut = HomeViewModel(repository: mockRepository)
        
        try await Task.sleep(nanoseconds: 100_000_000) // 0.1s to allow Task to complete
        
        // Then and verify
        sut.tertiaryBalance
            .drive(onNext: { actual in
                XCTAssertEqual(actual, expected)
            })
            .disposed(by: disposeBag)
    }
    
    @MainActor
    func test_givenRepositoryError_whenInitialising_thenDialogShouldBeSetToshow() async throws {
        // Setup
        let expected: AlertDialogType = .failureAlert(RepositoryErrors.badRequestError.localizedDescription)
        
        stub(mockRepository) { stub in
            when(stub.fetchAccountHolder()).thenThrow(RepositoryErrors.badRequestError)
        }
        
        // When
        let sut = HomeViewModel(repository: mockRepository)
        try await Task.sleep(nanoseconds: 100_000_000) // 0.1s to allow Task to complete
        
        // Then and verify
        sut.showAlert
            .drive(onNext: { actual in
                XCTAssertEqual(actual, expected)
            })
            .disposed(by: disposeBag)
    }
    
// MARK: - On Tap Handler Tests
    
    @MainActor
    func test_givenMissingAccountInformationRepositoryError_whenOnTopUpButtonTapTriggered_thenShowCreateGoalAlertShown() async throws {
        // Setup
        let accountHolder = AccountHolder(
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
                createdAt: isoDateFormatter.date(from: "2024-01-01T12:00:00.000Z")!,
                name: "Personal",
                feed: [
                    FeedItem(
                        feedItemUid: UUID(),
                        categoryUid: UUID(),
                        amount: CurrencyAndAmount(
                            currency: CurrencyType.GBP,
                            minorUnits: 150,
                        ),
                        sourceAmount: CurrencyAndAmount(
                            currency: CurrencyType.GBP,
                            minorUnits: 150,
                        ),
                        direction: DirectionType.OUT,
                        updatedAt: isoDateFormatter.date(from: "2024-01-01T12:00:00.000Z")!,
                        transactionTime: isoDateFormatter.date(from: "2024-01-01T12:00:00.000Z")!,
                        settlementTime: isoDateFormatter.date(from: "2024-01-01T12:00:00.000Z")!,
                        retryAllocationUntilTime: nil,
                        source: SourceType.MASTER_CARD,
                        sourceSubType: nil,
                        status: StatusType.SETTLED,
                        transactingApplicationUserUid: nil,
                        counterPartyType: CounterPartyType.CUSTOMER,
                        counterPartyName: "Sainsbury's Croydon",
                        counterPartySubEntityUid: nil,
                        counterPartySubEntityName: nil,
                        counterPartySubEntityIdentifier: nil,
                        counterPartySubEntitySubIdentifier: nil,
                        exchangeRate: nil,
                        totalFees: nil,
                        totalFeeAmount: nil,
                        reference: "Test reference",
                        country: CountryType.GB,
                        spendingCategory: SpendingCategoryType.OTHER,
                        userNote: nil,
                        roundUp: nil,
                        hasAttachment: false,
                        hasReceipt: false,
                        batchPaymentDetails: nil
                    )
                ],
                balance: Balance(
                    clearedBalance: CurrencyAndAmount(
                        currency: CurrencyType.GBP,
                        minorUnits: 400
                    ),
                    effectiveBalance: CurrencyAndAmount(
                        currency: CurrencyType.GBP,
                        minorUnits: 600
                    ),
                    pendingTransactions: CurrencyAndAmount(
                        currency: CurrencyType.GBP,
                        minorUnits: 800
                    )
                ),
                savingsGoal: nil
            )
        )
        
        stub(mockRepository) { stub in
            when(stub.fetchAccountHolder()).then { _ in
                return accountHolder
            }
            when(stub.fetchSavingsGoal()).thenThrow(RepositoryErrors.missingAccountInformationError)
        }
        
        let expected:AlertDialogType = .createGoal
        
        let sut = HomeViewModel(repository: mockRepository)
        
        // When
        sut.topUpButtonTapTrigger.accept(())
        try await Task.sleep(nanoseconds: 100_000_000) // 0.1s to allow Task to complete
        
        // Then and verify
        sut.showAlert
            .drive(onNext: { actual in
                XCTAssertEqual(actual, expected)
            })
            .disposed(by: disposeBag)
    }
    
    // TODO:
    @MainActor
    func test_givenSavingsGoalProvided_whenOnTopUpButtonTapTriggered_thenShowSendTopUpAmountAlertShown() async throws {
        // Setup
        let accountHolder = AccountHolder(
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
                createdAt: isoDateFormatter.date(from: "2024-01-01T12:00:00.000Z")!,
                name: "Personal",
                feed: [
                    FeedItem(
                        feedItemUid: UUID(),
                        categoryUid: UUID(),
                        amount: CurrencyAndAmount(
                            currency: CurrencyType.GBP,
                            minorUnits: 150,
                        ),
                        sourceAmount: CurrencyAndAmount(
                            currency: CurrencyType.GBP,
                            minorUnits: 150,
                        ),
                        direction: DirectionType.OUT,
                        updatedAt: isoDateFormatter.date(from: "2024-01-01T12:00:00.000Z")!,
                        transactionTime: isoDateFormatter.date(from: "2024-01-01T12:00:00.000Z")!,
                        settlementTime: isoDateFormatter.date(from: "2024-01-01T12:00:00.000Z")!,
                        retryAllocationUntilTime: nil,
                        source: SourceType.MASTER_CARD,
                        sourceSubType: nil,
                        status: StatusType.SETTLED,
                        transactingApplicationUserUid: nil,
                        counterPartyType: CounterPartyType.CUSTOMER,
                        counterPartyName: "Sainsbury's Croydon",
                        counterPartySubEntityUid: nil,
                        counterPartySubEntityName: nil,
                        counterPartySubEntityIdentifier: nil,
                        counterPartySubEntitySubIdentifier: nil,
                        exchangeRate: nil,
                        totalFees: nil,
                        totalFeeAmount: nil,
                        reference: "Test reference",
                        country: CountryType.GB,
                        spendingCategory: SpendingCategoryType.OTHER,
                        userNote: nil,
                        roundUp: nil,
                        hasAttachment: false,
                        hasReceipt: false,
                        batchPaymentDetails: nil
                    )
                ],
                balance: Balance(
                    clearedBalance: CurrencyAndAmount(
                        currency: CurrencyType.GBP,
                        minorUnits: 400
                    ),
                    effectiveBalance: CurrencyAndAmount(
                        currency: CurrencyType.GBP,
                        minorUnits: 600
                    ),
                    pendingTransactions: CurrencyAndAmount(
                        currency: CurrencyType.GBP,
                        minorUnits: 800
                    )
                ),
                savingsGoal: nil
            )
        )
        
        let savingsGoal = SavingsGoal(
            savingsGoalUid: UUID(),
            name: "Test Savings Goal",
            target: CurrencyAndAmount(
                currency: CurrencyType.GBP,
                minorUnits: 0
            ),
            totalSaved: CurrencyAndAmount(
                currency: CurrencyType.GBP,
                minorUnits: 0
            ),
            savedPercentage: 0,
            state: StateType.ACTIVE
        )
        
        stub(mockRepository) { stub in
            when(stub.fetchAccountHolder()).then { _ in
                return accountHolder
            }
            when(stub.fetchSavingsGoal()).then { _ in
                return savingsGoal
            }
        }
        
        let expected: AlertDialogType = .sendRoundUp(amount: "£0.50", goalName: savingsGoal.name)
        
        let sut = HomeViewModel(repository: mockRepository)
        try await Task.sleep(nanoseconds: 100_000_000) // 0.1s to allow Task to complete
        
        // When
        sut.topUpButtonTapTrigger.accept(())
        try await Task.sleep(nanoseconds: 100_000_000) // 0.1s to allow Task to complete
        
        sut.showAlert
            .drive(onNext: { actual in
                XCTAssertEqual(actual, expected)
            })
            .disposed(by: disposeBag)
    }
    
    @MainActor
    func test_givenValidReturn_whenOnCreateNewGoalButtonTapped_thenSendRoundUpAlertShown() async throws {
        // Setup
        let accountHolder = AccountHolder(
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
                createdAt: isoDateFormatter.date(from: "2024-01-01T12:00:00.000Z")!,
                name: "Personal",
                feed: [
                    FeedItem(
                        feedItemUid: UUID(),
                        categoryUid: UUID(),
                        amount: CurrencyAndAmount(
                            currency: CurrencyType.GBP,
                            minorUnits: 150,
                        ),
                        sourceAmount: CurrencyAndAmount(
                            currency: CurrencyType.GBP,
                            minorUnits: 150,
                        ),
                        direction: DirectionType.OUT,
                        updatedAt: isoDateFormatter.date(from: "2024-01-01T12:00:00.000Z")!,
                        transactionTime: isoDateFormatter.date(from: "2024-01-01T12:00:00.000Z")!,
                        settlementTime: isoDateFormatter.date(from: "2024-01-01T12:00:00.000Z")!,
                        retryAllocationUntilTime: nil,
                        source: SourceType.MASTER_CARD,
                        sourceSubType: nil,
                        status: StatusType.SETTLED,
                        transactingApplicationUserUid: nil,
                        counterPartyType: CounterPartyType.CUSTOMER,
                        counterPartyName: "Sainsbury's Croydon",
                        counterPartySubEntityUid: nil,
                        counterPartySubEntityName: nil,
                        counterPartySubEntityIdentifier: nil,
                        counterPartySubEntitySubIdentifier: nil,
                        exchangeRate: nil,
                        totalFees: nil,
                        totalFeeAmount: nil,
                        reference: "Test reference",
                        country: CountryType.GB,
                        spendingCategory: SpendingCategoryType.OTHER,
                        userNote: nil,
                        roundUp: nil,
                        hasAttachment: false,
                        hasReceipt: false,
                        batchPaymentDetails: nil
                    )
                ],
                balance: Balance(
                    clearedBalance: CurrencyAndAmount(
                        currency: CurrencyType.GBP,
                        minorUnits: 400
                    ),
                    effectiveBalance: CurrencyAndAmount(
                        currency: CurrencyType.GBP,
                        minorUnits: 600
                    ),
                    pendingTransactions: CurrencyAndAmount(
                        currency: CurrencyType.GBP,
                        minorUnits: 800
                    )
                ),
                savingsGoal: nil
            )
        )
        
        let savingsGoal = SavingsGoal(
            savingsGoalUid: UUID(),
            name: "Test Savings Goal",
            target: CurrencyAndAmount(
                currency: CurrencyType.GBP,
                minorUnits: 0
            ),
            totalSaved: CurrencyAndAmount(
                currency: CurrencyType.GBP,
                minorUnits: 0
            ),
            savedPercentage: 0,
            state: StateType.ACTIVE
        )
        
        stub(mockRepository) { stub in
            when(stub.fetchAccountHolder()).then { _ in
                return accountHolder
            }
            when(stub.createSavingsGoal()).then { _ in
                return savingsGoal
            }
        }
        
        let expected: AlertDialogType = .sendRoundUp(amount: "£0.50", goalName: savingsGoal.name)
        
        let sut = HomeViewModel(repository: mockRepository)
        try await Task.sleep(nanoseconds: 100_000_000) // 0.1s to allow Task to complete
        
        // When
        sut.createNewGoalButtonTapTrigger.accept(())
        try await Task.sleep(nanoseconds: 100_000_000) // 0.1s to allow Task to complete
        
        sut.showAlert
            .drive(onNext: { actual in
                XCTAssertEqual(actual, expected)
            })
            .disposed(by: disposeBag)
    }
    
// MARK: - On Send Round Up Button Tap Tests
    
    @MainActor
    func test_givenSuccess_whenOnSendRoundUpButtonTapped_thenConfirmationDialogShown() async throws {
        // Setup
        let accountHolder = AccountHolder(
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
                createdAt: isoDateFormatter.date(from: "2024-01-01T12:00:00.000Z")!,
                name: "Personal",
                feed: [
                    FeedItem(
                        feedItemUid: UUID(),
                        categoryUid: UUID(),
                        amount: CurrencyAndAmount(
                            currency: CurrencyType.GBP,
                            minorUnits: 150,
                        ),
                        sourceAmount: CurrencyAndAmount(
                            currency: CurrencyType.GBP,
                            minorUnits: 150,
                        ),
                        direction: DirectionType.OUT,
                        updatedAt: isoDateFormatter.date(from: "2024-01-01T12:00:00.000Z")!,
                        transactionTime: isoDateFormatter.date(from: "2024-01-01T12:00:00.000Z")!,
                        settlementTime: isoDateFormatter.date(from: "2024-01-01T12:00:00.000Z")!,
                        retryAllocationUntilTime: nil,
                        source: SourceType.MASTER_CARD,
                        sourceSubType: nil,
                        status: StatusType.SETTLED,
                        transactingApplicationUserUid: nil,
                        counterPartyType: CounterPartyType.CUSTOMER,
                        counterPartyName: "Sainsbury's Croydon",
                        counterPartySubEntityUid: nil,
                        counterPartySubEntityName: nil,
                        counterPartySubEntityIdentifier: nil,
                        counterPartySubEntitySubIdentifier: nil,
                        exchangeRate: nil,
                        totalFees: nil,
                        totalFeeAmount: nil,
                        reference: "Test reference",
                        country: CountryType.GB,
                        spendingCategory: SpendingCategoryType.OTHER,
                        userNote: nil,
                        roundUp: nil,
                        hasAttachment: false,
                        hasReceipt: false,
                        batchPaymentDetails: nil
                    )
                ],
                balance: Balance(
                    clearedBalance: CurrencyAndAmount(
                        currency: CurrencyType.GBP,
                        minorUnits: 400
                    ),
                    effectiveBalance: CurrencyAndAmount(
                        currency: CurrencyType.GBP,
                        minorUnits: 600
                    ),
                    pendingTransactions: CurrencyAndAmount(
                        currency: CurrencyType.GBP,
                        minorUnits: 800
                    )
                ),
                savingsGoal: nil
            )
        )
        
        let savingsGoal = SavingsGoal(
            savingsGoalUid: UUID(),
            name: "Test Savings Space",
            target: nil,
            totalSaved: CurrencyAndAmount(
                currency: CurrencyType.GBP,
                minorUnits: 50
            ),
            savedPercentage: 0,
            state: StateType.ACTIVE
        )
        
        let result = true
        
        let topUpRequest = CurrencyAndAmount(currency: CurrencyType.GBP, minorUnits: 50)
        
        stub(mockRepository) { stub in
            when(stub.fetchAccountHolder()).then { _ in
                return accountHolder
            }
            when(stub.sendToSavingsGoal(amount: any())).then { _ in
                return result
            }
            
            when(stub.fetchSavingsGoal()).then { _ in
                return savingsGoal
            }
        }
        
        let expected: AlertDialogType = .transferComplete(
            sendAmount: topUpRequest.formattedBalance,
            goalName: savingsGoal.name,
            totalAmount: savingsGoal.totalSaved.formattedBalance,
        )
        
        // When
        sut = HomeViewModel(repository: mockRepository)
        try await Task.sleep(nanoseconds: 100_000_000) // 0.1s to allow Task to complete
        
        sut.sendRoundUpButtonTapTrigger.accept(())
        try await Task.sleep(nanoseconds: 100_000_000) // 0.1s to allow Task to complete
        
        // Then and verify
        sut.showAlert
            .drive(onNext: { actual in
                XCTAssertEqual(actual, expected)
            })
            .disposed(by: disposeBag)
    }
    
    @MainActor
    func test_givenFailure_whenOnSendRoundUpButtonTapped_thenFailureDialogShown() async throws {
        // Setup
        let accountHolder = AccountHolder(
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
                createdAt: isoDateFormatter.date(from: "2024-01-01T12:00:00.000Z")!,
                name: "Personal",
                feed: [
                    FeedItem(
                        feedItemUid: UUID(),
                        categoryUid: UUID(),
                        amount: CurrencyAndAmount(
                            currency: CurrencyType.GBP,
                            minorUnits: 150,
                        ),
                        sourceAmount: CurrencyAndAmount(
                            currency: CurrencyType.GBP,
                            minorUnits: 150,
                        ),
                        direction: DirectionType.OUT,
                        updatedAt: isoDateFormatter.date(from: "2024-01-01T12:00:00.000Z")!,
                        transactionTime: isoDateFormatter.date(from: "2024-01-01T12:00:00.000Z")!,
                        settlementTime: isoDateFormatter.date(from: "2024-01-01T12:00:00.000Z")!,
                        retryAllocationUntilTime: nil,
                        source: SourceType.MASTER_CARD,
                        sourceSubType: nil,
                        status: StatusType.SETTLED,
                        transactingApplicationUserUid: nil,
                        counterPartyType: CounterPartyType.CUSTOMER,
                        counterPartyName: "Sainsbury's Croydon",
                        counterPartySubEntityUid: nil,
                        counterPartySubEntityName: nil,
                        counterPartySubEntityIdentifier: nil,
                        counterPartySubEntitySubIdentifier: nil,
                        exchangeRate: nil,
                        totalFees: nil,
                        totalFeeAmount: nil,
                        reference: "Test reference",
                        country: CountryType.GB,
                        spendingCategory: SpendingCategoryType.OTHER,
                        userNote: nil,
                        roundUp: nil,
                        hasAttachment: false,
                        hasReceipt: false,
                        batchPaymentDetails: nil
                    )
                ],
                balance: Balance(
                    clearedBalance: CurrencyAndAmount(
                        currency: CurrencyType.GBP,
                        minorUnits: 400
                    ),
                    effectiveBalance: CurrencyAndAmount(
                        currency: CurrencyType.GBP,
                        minorUnits: 600
                    ),
                    pendingTransactions: CurrencyAndAmount(
                        currency: CurrencyType.GBP,
                        minorUnits: 800
                    )
                ),
                savingsGoal: nil
            )
        )
        
        let savingsGoal = SavingsGoal(
            savingsGoalUid: UUID(),
            name: "Test Savings Space",
            target: nil,
            totalSaved: CurrencyAndAmount(
                currency: CurrencyType.GBP,
                minorUnits: 50
            ),
            savedPercentage: 0,
            state: StateType.ACTIVE
        )
        
        let result = false
        
        stub(mockRepository) { stub in
            when(stub.fetchAccountHolder()).then { _ in
                return accountHolder
            }
            when(stub.sendToSavingsGoal(amount: any())).then { _ in
                return result
            }
            
            when(stub.fetchSavingsGoal()).then { _ in
                return savingsGoal
            }
        }
        
        let expected: AlertDialogType = .failureAlert("Unable to send the amount of £0.50 to the space.")
        
        // When
        sut = HomeViewModel(repository: mockRepository)
        try await Task.sleep(nanoseconds: 100_000_000) // 0.1s to allow Task to complete
        
        sut.sendRoundUpButtonTapTrigger.accept(())
        try await Task.sleep(nanoseconds: 100_000_000) // 0.1s to allow Task to complete
        
        // Then and verify
        sut.showAlert
            .drive(onNext: { actual in
                XCTAssertEqual(actual, expected)
            })
            .disposed(by: disposeBag)
    }
}
