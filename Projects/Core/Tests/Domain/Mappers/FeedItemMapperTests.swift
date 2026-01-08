//
//  FeedItemMapperTests.swift
//  CoreTests
//
//  Created by Jamie-Rhys Edwards on 03/01/2026.
//

import XCTest
import RealmSwift
@testable import Core

final class FeedItemMapperTests: XCTestCase {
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
    
    func test_DTOtoDomain_whenValidParams_whenMapping_thenReturnsValidDomainObject() {
        // Setup
        let dto = FeedItemDto(
            feedItemUid: UUID().uuidString,
            categoryUid: UUID().uuidString,
            amount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400,
            ),
            sourceAmount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400,
            ),
            direction: DirectionType.OUT.toString(),
            updatedAt: "2025-08-17T21:00:11.853Z",
            transactionTime: "2025-08-17T21:00:11.853Z",
            settlementTime: "2025-08-17T21:00:11.853Z",
            retryAllocationUntilTime: "2025-08-17T21:00:11.853Z",
            source: SourceType.MASTER_CARD.toString(),
            sourceSubType: SourceSubType.CHIP_AND_PIN.toString(),
            status: StatusType.SETTLED.toString(),
            transactingApplicationUserUid: UUID().uuidString,
            counterPartyType: CounterPartyType.CUSTOMER.toString(),
            counterPartyName: "Sainsbury's Croydon",
            counterPartySubEntityUid: UUID().uuidString,
            counterPartySubEntityName: "Not provided",
            counterPartySubEntityIdentifier: "identifier",
            counterPartySubEntitySubIdentifier: "sub_identifier",
            exchangeRate: 234123,
            totalFees: 223141,
            totalFeeAmount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            reference: "some-reference",
            country: CountryType.GB.toString(),
            spendingCategory: SpendingCategoryType.SHOPPING.toString(),
            userNote: "submit receipt",
            roundUp: AssociatedFeedRoundUpDto(
                goalCategoryUid: UUID().uuidString,
                amount: CurrencyAndAmountDto(
                    currency: CurrencyType.GBP.toString(),
                    minorUnits: 400,
                )
            ),
            hasAttachment: false,
            hasReceipt: false,
            batchPaymentDetails: nil
        )
        
        let expected = FeedItem(
            feedItemUid: UUID(uuidString: dto.feedItemUid)!,
            categoryUid: UUID(uuidString: dto.categoryUid)!,
            amount: CurrencyAndAmount(
                currency: CurrencyType.from(string: dto.amount.currency)!,
                minorUnits: dto.amount.minorUnits
            ),
            sourceAmount: CurrencyAndAmount(
                currency: CurrencyType.from(string: dto.sourceAmount.currency)!,
                minorUnits: dto.amount.minorUnits
            ),
            direction: DirectionType.from(string: dto.direction)!,
            updatedAt: dateFormatter.date(from: dto.updatedAt)!,
            transactionTime: dateFormatter.date(from: dto.transactionTime)!,
            settlementTime: dateFormatter.date(from: dto.settlementTime)!,
            retryAllocationUntilTime: dateFormatter.date(from: dto.retryAllocationUntilTime)!,
            source: SourceType.from(string: dto.source)!,
            sourceSubType: SourceSubType.from(string: dto.sourceSubType)!,
            status: StatusType.from(string: dto.status)!,
            transactingApplicationUserUid: UUID(uuidString: dto.transactingApplicationUserUid)!,
            counterPartyType: CounterPartyType.from(string: dto.counterPartyType)!,
            counterPartyName: dto.counterPartyName,
            counterPartySubEntityUid: UUID(uuidString: dto.counterPartySubEntityUid)!,
            counterPartySubEntityName: dto.counterPartySubEntityName,
            counterPartySubEntityIdentifier: dto.counterPartySubEntityIdentifier,
            counterPartySubEntitySubIdentifier: dto.counterPartySubEntitySubIdentifier,
            exchangeRate: dto.exchangeRate,
            totalFees: dto.totalFees,
            totalFeeAmount: CurrencyAndAmount(
                currency: CurrencyType.from(string: dto.totalFeeAmount!.currency)!,
                minorUnits: dto.totalFeeAmount!.minorUnits
            ),
            reference: dto.reference,
            country: CountryType.from(string: dto.country)!,
            spendingCategory: SpendingCategoryType.from(string: dto.spendingCategory)!,
            userNote: dto.userNote,
            roundUp: AssociatedFeedRoundUp(
                goalCategoryUid: UUID(uuidString: dto.roundUp!.goalCategoryUid)!,
                amount: CurrencyAndAmount(
                    currency: CurrencyType.from(string: dto.roundUp!.amount.currency)!,
                    minorUnits: dto.roundUp!.amount.minorUnits,
                )
            ),
            hasAttachment: dto.hasAttachment,
            hasReceipt: dto.hasReceipt,
            batchPaymentDetails: nil
        )
        
        // When
        let actual = try? FeedItemMapper.toDomain(from: dto)
        
        // When and Then
        XCTAssertEqual(actual?.feedItemUid, expected.feedItemUid)
        XCTAssertEqual(actual?.categoryUid, expected.categoryUid)
        XCTAssertEqual(actual?.amount.currency, expected.amount.currency)
        XCTAssertEqual(actual?.amount.minorUnits, expected.amount.minorUnits)
        XCTAssertEqual(actual?.sourceAmount.currency, expected.sourceAmount.currency)
        XCTAssertEqual(actual?.sourceAmount.minorUnits, expected.sourceAmount.minorUnits)
        XCTAssertEqual(actual?.direction, expected.direction)
        XCTAssertEqual(actual?.updatedAt, expected.updatedAt)
        XCTAssertEqual(actual?.transactionTime, expected.transactionTime)
        XCTAssertEqual(actual?.settlementTime, expected.settlementTime)
        XCTAssertEqual(actual?.retryAllocationUntilTime, expected.retryAllocationUntilTime)
        XCTAssertEqual(actual?.source, expected.source)
        XCTAssertEqual(actual?.sourceSubType, expected.sourceSubType)
        XCTAssertEqual(actual?.status, expected.status)
        XCTAssertEqual(actual?.transactingApplicationUserUid, expected.transactingApplicationUserUid)
        XCTAssertEqual(actual?.counterPartyType, expected.counterPartyType)
        XCTAssertEqual(actual?.counterPartyName, expected.counterPartyName)
        XCTAssertEqual(actual?.counterPartySubEntityUid, expected.counterPartySubEntityUid)
        XCTAssertEqual(actual?.counterPartySubEntityName, expected.counterPartySubEntityName)
        XCTAssertEqual(actual?.counterPartySubEntityIdentifier, expected.counterPartySubEntityIdentifier)
        XCTAssertEqual(actual?.counterPartySubEntitySubIdentifier, expected.counterPartySubEntitySubIdentifier)
        XCTAssertEqual(actual?.exchangeRate, expected.exchangeRate)
        XCTAssertEqual(actual?.totalFees, expected.totalFees)
        XCTAssertEqual(actual?.totalFeeAmount?.currency, expected.totalFeeAmount?.currency)
        XCTAssertEqual(actual?.totalFeeAmount?.minorUnits, expected.totalFeeAmount?.minorUnits)
        XCTAssertEqual(actual?.reference, expected.reference)
        XCTAssertEqual(actual?.hasAttachment, expected.hasAttachment)
        XCTAssertEqual(actual?.hasReceipt, expected.hasReceipt)
        XCTAssertEqual(actual?.batchPaymentDetails, expected.batchPaymentDetails)
    }
    
    func test_DTOtoDomain_whenTotalFeeAmountIsNil_whenMapping_thenReturnsValidDomainObject() {
        // Setup
        let dto = FeedItemDto(
            feedItemUid: UUID().uuidString,
            categoryUid: UUID().uuidString,
            amount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400,
            ),
            sourceAmount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400,
            ),
            direction: DirectionType.OUT.toString(),
            updatedAt: dateFormatter.string(from: date),
            transactionTime: dateFormatter.string(from: date),
            settlementTime: dateFormatter.string(from: date),
            retryAllocationUntilTime: dateFormatter.string(from: date),
            source: SourceType.MASTER_CARD.toString(),
            sourceSubType: SourceSubType.CHIP_AND_PIN.toString(),
            status: StatusType.SETTLED.toString(),
            transactingApplicationUserUid: UUID().uuidString,
            counterPartyType: CounterPartyType.CUSTOMER.toString(),
            counterPartyName: "Sainsbury's Croydon",
            counterPartySubEntityUid: UUID().uuidString,
            counterPartySubEntityName: "Not provided",
            counterPartySubEntityIdentifier: "identifier",
            counterPartySubEntitySubIdentifier: "sub_identifier",
            exchangeRate: 234123,
            totalFees: 223141,
            totalFeeAmount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            reference: "some-reference",
            country: CountryType.GB.toString(),
            spendingCategory: SpendingCategoryType.SHOPPING.toString(),
            userNote: "submit receipt",
            roundUp: nil,
            hasAttachment: false,
            hasReceipt: false,
            batchPaymentDetails: nil
        )
        
        let expected = FeedItem(
            feedItemUid: UUID(uuidString: dto.feedItemUid)!,
            categoryUid: UUID(uuidString: dto.categoryUid)!,
            amount: CurrencyAndAmount(
                currency: CurrencyType.from(string: dto.amount.currency)!,
                minorUnits: dto.amount.minorUnits
            ),
            sourceAmount: CurrencyAndAmount(
                currency: CurrencyType.from(string: dto.sourceAmount.currency)!,
                minorUnits: dto.amount.minorUnits
            ),
            direction: DirectionType.from(string: dto.direction)!,
            updatedAt: dateFormatter.date(from: dto.updatedAt)!,
            transactionTime: dateFormatter.date(from: dto.transactionTime)!,
            settlementTime: dateFormatter.date(from: dto.settlementTime)!,
            retryAllocationUntilTime: dateFormatter.date(from: dto.retryAllocationUntilTime)!,
            source: SourceType.from(string: dto.source)!,
            sourceSubType: SourceSubType.from(string: dto.sourceSubType)!,
            status: StatusType.from(string: dto.status)!,
            transactingApplicationUserUid: UUID(uuidString: dto.transactingApplicationUserUid)!,
            counterPartyType: CounterPartyType.from(string: dto.counterPartyType)!,
            counterPartyName: dto.counterPartyName,
            counterPartySubEntityUid: UUID(uuidString: dto.counterPartySubEntityUid)!,
            counterPartySubEntityName: dto.counterPartySubEntityName,
            counterPartySubEntityIdentifier: dto.counterPartySubEntityIdentifier,
            counterPartySubEntitySubIdentifier: dto.counterPartySubEntitySubIdentifier,
            exchangeRate: dto.exchangeRate,
            totalFees: dto.totalFees,
            totalFeeAmount: CurrencyAndAmount(
                currency: CurrencyType.from(string: dto.totalFeeAmount!.currency)!,
                minorUnits: dto.totalFeeAmount!.minorUnits
            ),
            reference: dto.reference,
            country: CountryType.from(string: dto.country)!,
            spendingCategory: SpendingCategoryType.from(string: dto.spendingCategory)!,
            userNote: dto.userNote,
            roundUp: nil,
            hasAttachment: dto.hasAttachment,
            hasReceipt: dto.hasReceipt,
            batchPaymentDetails: nil
        )
        
        // When
        let actual = try? FeedItemMapper.toDomain(from: dto)
        
        // When and Then
        XCTAssertEqual(actual?.feedItemUid, expected.feedItemUid)
        XCTAssertEqual(actual?.categoryUid, expected.categoryUid)
        XCTAssertEqual(actual?.amount.currency, expected.amount.currency)
        XCTAssertEqual(actual?.amount.minorUnits, expected.amount.minorUnits)
        XCTAssertEqual(actual?.sourceAmount.currency, expected.sourceAmount.currency)
        XCTAssertEqual(actual?.sourceAmount.minorUnits, expected.sourceAmount.minorUnits)
        XCTAssertEqual(actual?.direction, expected.direction)
        XCTAssertEqual(actual?.updatedAt, expected.updatedAt)
        XCTAssertEqual(actual?.transactionTime, expected.transactionTime)
        XCTAssertEqual(actual?.settlementTime, expected.settlementTime)
        XCTAssertEqual(actual?.retryAllocationUntilTime, expected.retryAllocationUntilTime)
        XCTAssertEqual(actual?.source, expected.source)
        XCTAssertEqual(actual?.sourceSubType, expected.sourceSubType)
        XCTAssertEqual(actual?.status, expected.status)
        XCTAssertEqual(actual?.transactingApplicationUserUid, expected.transactingApplicationUserUid)
        XCTAssertEqual(actual?.counterPartyType, expected.counterPartyType)
        XCTAssertEqual(actual?.counterPartyName, expected.counterPartyName)
        XCTAssertEqual(actual?.counterPartySubEntityUid, expected.counterPartySubEntityUid)
        XCTAssertEqual(actual?.counterPartySubEntityName, expected.counterPartySubEntityName)
        XCTAssertEqual(actual?.counterPartySubEntityIdentifier, expected.counterPartySubEntityIdentifier)
        XCTAssertEqual(actual?.counterPartySubEntitySubIdentifier, expected.counterPartySubEntitySubIdentifier)
        XCTAssertEqual(actual?.exchangeRate, actual?.exchangeRate)
        XCTAssertEqual(actual?.totalFees, expected.totalFees)
        XCTAssertEqual(actual?.totalFeeAmount?.currency, expected.totalFeeAmount?.currency)
        XCTAssertEqual(actual?.totalFeeAmount?.minorUnits, expected.totalFeeAmount?.minorUnits)
        XCTAssertEqual(actual?.reference, expected.reference)
        XCTAssertEqual(actual?.hasAttachment, expected.hasAttachment)
        XCTAssertEqual(actual?.hasReceipt, expected.hasReceipt)
        XCTAssertEqual(actual?.batchPaymentDetails, expected.batchPaymentDetails)
    }
    
    func test_DTOtoDomain_whenRoundUpIsNil_whenMapping_thenReturnsValidDomainObject() {
        // Setup
        let dto = FeedItemDto(
            feedItemUid: UUID().uuidString,
            categoryUid: UUID().uuidString,
            amount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400,
            ),
            sourceAmount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400,
            ),
            direction: DirectionType.OUT.toString(),
            updatedAt: dateFormatter.string(from: date),
            transactionTime: dateFormatter.string(from: date),
            settlementTime: dateFormatter.string(from: date),
            retryAllocationUntilTime: dateFormatter.string(from: date),
            source: SourceType.MASTER_CARD.toString(),
            sourceSubType: SourceSubType.CHIP_AND_PIN.toString(),
            status: StatusType.SETTLED.toString(),
            transactingApplicationUserUid: UUID().uuidString,
            counterPartyType: CounterPartyType.CUSTOMER.toString(),
            counterPartyName: "Sainsbury's Croydon",
            counterPartySubEntityUid: UUID().uuidString,
            counterPartySubEntityName: "Not provided",
            counterPartySubEntityIdentifier: "identifier",
            counterPartySubEntitySubIdentifier: "sub_identifier",
            exchangeRate: 234123,
            totalFees: 223141,
            totalFeeAmount: nil,
            reference: "some-reference",
            country: CountryType.GB.toString(),
            spendingCategory: SpendingCategoryType.SHOPPING.toString(),
            userNote: "submit receipt",
            roundUp: AssociatedFeedRoundUpDto(
                goalCategoryUid: UUID().uuidString,
                amount: CurrencyAndAmountDto(
                    currency: CurrencyType.GBP.toString(),
                    minorUnits: 400,
                )
            ),
            hasAttachment: false,
            hasReceipt: false,
            batchPaymentDetails: nil
        )
        
        let expected = FeedItem(
            feedItemUid: UUID(uuidString: dto.feedItemUid)!,
            categoryUid: UUID(uuidString: dto.categoryUid)!,
            amount: CurrencyAndAmount(
                currency: CurrencyType.from(string: dto.amount.currency)!,
                minorUnits: dto.amount.minorUnits
            ),
            sourceAmount: CurrencyAndAmount(
                currency: CurrencyType.from(string: dto.sourceAmount.currency)!,
                minorUnits: dto.amount.minorUnits
            ),
            direction: DirectionType.from(string: dto.direction)!,
            updatedAt: dateFormatter.date(from: dto.updatedAt)!,
            transactionTime: dateFormatter.date(from: dto.transactionTime)!,
            settlementTime: dateFormatter.date(from: dto.settlementTime)!,
            retryAllocationUntilTime: dateFormatter.date(from: dto.retryAllocationUntilTime)!,
            source: SourceType.from(string: dto.source)!,
            sourceSubType: SourceSubType.from(string: dto.sourceSubType)!,
            status: StatusType.from(string: dto.status)!,
            transactingApplicationUserUid: UUID(uuidString: dto.transactingApplicationUserUid)!,
            counterPartyType: CounterPartyType.from(string: dto.counterPartyType)!,
            counterPartyName: dto.counterPartyName,
            counterPartySubEntityUid: UUID(uuidString: dto.counterPartySubEntityUid)!,
            counterPartySubEntityName: dto.counterPartySubEntityName,
            counterPartySubEntityIdentifier: dto.counterPartySubEntityIdentifier,
            counterPartySubEntitySubIdentifier: dto.counterPartySubEntitySubIdentifier,
            exchangeRate: dto.exchangeRate,
            totalFees: dto.totalFees,
            totalFeeAmount: nil,
            reference: dto.reference,
            country: CountryType.from(string: dto.country)!,
            spendingCategory: SpendingCategoryType.from(string: dto.spendingCategory)!,
            userNote: dto.userNote,
            roundUp: AssociatedFeedRoundUp(
                goalCategoryUid: UUID(uuidString: dto.roundUp!.goalCategoryUid)!,
                amount: CurrencyAndAmount(
                    currency: CurrencyType.from(string: dto.roundUp!.amount.currency)!,
                    minorUnits: dto.roundUp!.amount.minorUnits,
                )
            ),
            hasAttachment: dto.hasAttachment,
            hasReceipt: dto.hasReceipt,
            batchPaymentDetails: nil
        )
        
        // When
        let actual = try? FeedItemMapper.toDomain(from: dto)
        
        // When and Then
        XCTAssertEqual(actual?.feedItemUid, expected.feedItemUid)
        XCTAssertEqual(actual?.categoryUid, expected.categoryUid)
        XCTAssertEqual(actual?.amount.currency, expected.amount.currency)
        XCTAssertEqual(actual?.amount.minorUnits, expected.amount.minorUnits)
        XCTAssertEqual(actual?.sourceAmount.currency, expected.sourceAmount.currency)
        XCTAssertEqual(actual?.sourceAmount.minorUnits, expected.sourceAmount.minorUnits)
        XCTAssertEqual(actual?.direction, expected.direction)
        XCTAssertEqual(actual?.updatedAt, expected.updatedAt)
        XCTAssertEqual(actual?.transactionTime, expected.transactionTime)
        XCTAssertEqual(actual?.settlementTime, expected.settlementTime)
        XCTAssertEqual(actual?.retryAllocationUntilTime, expected.retryAllocationUntilTime)
        XCTAssertEqual(actual?.source, expected.source)
        XCTAssertEqual(actual?.sourceSubType, expected.sourceSubType)
        XCTAssertEqual(actual?.status, expected.status)
        XCTAssertEqual(actual?.transactingApplicationUserUid, expected.transactingApplicationUserUid)
        XCTAssertEqual(actual?.counterPartyType, expected.counterPartyType)
        XCTAssertEqual(actual?.counterPartyName, expected.counterPartyName)
        XCTAssertEqual(actual?.counterPartySubEntityUid, expected.counterPartySubEntityUid)
        XCTAssertEqual(actual?.counterPartySubEntityName, expected.counterPartySubEntityName)
        XCTAssertEqual(actual?.counterPartySubEntityIdentifier, expected.counterPartySubEntityIdentifier)
        XCTAssertEqual(actual?.counterPartySubEntitySubIdentifier, expected.counterPartySubEntitySubIdentifier)
        XCTAssertEqual(actual?.exchangeRate, actual?.exchangeRate)
        XCTAssertEqual(actual?.totalFees, expected.totalFees)
        XCTAssertEqual(actual?.totalFeeAmount?.currency, expected.totalFeeAmount?.currency)
        XCTAssertEqual(actual?.totalFeeAmount?.minorUnits, expected.totalFeeAmount?.minorUnits)
        XCTAssertEqual(actual?.reference, expected.reference)
        XCTAssertEqual(actual?.hasAttachment, expected.hasAttachment)
        XCTAssertEqual(actual?.hasReceipt, expected.hasReceipt)
        XCTAssertEqual(actual?.batchPaymentDetails, expected.batchPaymentDetails)
    }
    
    func test_DTOtoDomain_whenFeedItemUidMalformed_whenMapping_thenInvalidUUIDFormatMappingErrorThrown() {
        // Setup
        let dto = FeedItemDto(
            feedItemUid: "not-a-valid-uuid",
            categoryUid: UUID().uuidString,
            amount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400,
            ),
            sourceAmount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400,
            ),
            direction: DirectionType.OUT.toString(),
            updatedAt: dateFormatter.string(from: date),
            transactionTime: dateFormatter.string(from: date),
            settlementTime: dateFormatter.string(from: date),
            retryAllocationUntilTime: dateFormatter.string(from: date),
            source: SourceType.MASTER_CARD.toString(),
            sourceSubType: SourceSubType.CHIP_AND_PIN.toString(),
            status: StatusType.SETTLED.toString(),
            transactingApplicationUserUid: UUID().uuidString,
            counterPartyType: CounterPartyType.CUSTOMER.toString(),
            counterPartyName: "Sainsbury's Croydon",
            counterPartySubEntityUid: UUID().uuidString,
            counterPartySubEntityName: "Not provided",
            counterPartySubEntityIdentifier: "identifier",
            counterPartySubEntitySubIdentifier: "sub_identifier",
            exchangeRate: 234123,
            totalFees: 223141,
            totalFeeAmount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            reference: "some-reference",
            country: CountryType.GB.toString(),
            spendingCategory: SpendingCategoryType.SHOPPING.toString(),
            userNote: "submit receipt",
            roundUp: AssociatedFeedRoundUpDto(
                goalCategoryUid: UUID().uuidString,
                amount: CurrencyAndAmountDto(
                    currency: CurrencyType.GBP.toString(),
                    minorUnits: 400,
                )
            ),
            hasAttachment: false,
            hasReceipt: false,
            batchPaymentDetails: nil
        )
        
        let expected = MappingErrors.invalidUUIDFormat
        
        // When, Then and Verify
        XCTAssertThrowsError(try FeedItemMapper.toDomain(from: dto)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    func test_DTOtoDomain_whenCategoryUidMalformed_whenMapping_thenInvalidUUIDFormatMappingErrorThrown() {
        // Setup
        let dto = FeedItemDto(
            feedItemUid: UUID().uuidString,
            categoryUid: "not-a-valid-uuid",
            amount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400,
            ),
            sourceAmount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400,
            ),
            direction: DirectionType.OUT.toString(),
            updatedAt: dateFormatter.string(from: date),
            transactionTime: dateFormatter.string(from: date),
            settlementTime: dateFormatter.string(from: date),
            retryAllocationUntilTime: dateFormatter.string(from: date),
            source: SourceType.MASTER_CARD.toString(),
            sourceSubType: SourceSubType.CHIP_AND_PIN.toString(),
            status: StatusType.SETTLED.toString(),
            transactingApplicationUserUid: UUID().uuidString,
            counterPartyType: CounterPartyType.CUSTOMER.toString(),
            counterPartyName: "Sainsbury's Croydon",
            counterPartySubEntityUid: UUID().uuidString,
            counterPartySubEntityName: "Not provided",
            counterPartySubEntityIdentifier: "identifier",
            counterPartySubEntitySubIdentifier: "sub_identifier",
            exchangeRate: 234123,
            totalFees: 223141,
            totalFeeAmount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            reference: "some-reference",
            country: CountryType.GB.toString(),
            spendingCategory: SpendingCategoryType.SHOPPING.toString(),
            userNote: "submit receipt",
            roundUp: AssociatedFeedRoundUpDto(
                goalCategoryUid: UUID().uuidString,
                amount: CurrencyAndAmountDto(
                    currency: CurrencyType.GBP.toString(),
                    minorUnits: 400,
                )
            ),
            hasAttachment: false,
            hasReceipt: false,
            batchPaymentDetails: nil
        )
        
        let expected = MappingErrors.invalidUUIDFormat
        
        // When, Then and Verify
        XCTAssertThrowsError(try FeedItemMapper.toDomain(from: dto)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    func test_DTOtoDomain_whenTransactingApplicationUserUidMalformed_whenMapping_thenInvalidUUIDFormatMappingErrorThrown() {
        // Setup
        let dto = FeedItemDto(
            feedItemUid: UUID().uuidString,
            categoryUid: UUID().uuidString,
            amount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400,
            ),
            sourceAmount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400,
            ),
            direction: DirectionType.OUT.toString(),
            updatedAt: dateFormatter.string(from: date),
            transactionTime: dateFormatter.string(from: date),
            settlementTime: dateFormatter.string(from: date),
            retryAllocationUntilTime: dateFormatter.string(from: date),
            source: SourceType.MASTER_CARD.toString(),
            sourceSubType: SourceSubType.CHIP_AND_PIN.toString(),
            status: StatusType.SETTLED.toString(),
            transactingApplicationUserUid: "not-a-valid-uuid",
            counterPartyType: CounterPartyType.CUSTOMER.toString(),
            counterPartyName: "Sainsbury's Croydon",
            counterPartySubEntityUid: UUID().uuidString,
            counterPartySubEntityName: "Not provided",
            counterPartySubEntityIdentifier: "identifier",
            counterPartySubEntitySubIdentifier: "sub_identifier",
            exchangeRate: 234123,
            totalFees: 223141,
            totalFeeAmount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            reference: "some-reference",
            country: CountryType.GB.toString(),
            spendingCategory: SpendingCategoryType.SHOPPING.toString(),
            userNote: "submit receipt",
            roundUp: AssociatedFeedRoundUpDto(
                goalCategoryUid: UUID().uuidString,
                amount: CurrencyAndAmountDto(
                    currency: CurrencyType.GBP.toString(),
                    minorUnits: 400,
                )
            ),
            hasAttachment: false,
            hasReceipt: false,
            batchPaymentDetails: nil
        )
        
        let expected = MappingErrors.invalidUUIDFormat
        
        // When, Then and Verify
        XCTAssertThrowsError(try FeedItemMapper.toDomain(from: dto)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    func test_DTOtoDomain_whenCounterPartySubEntityUidMalformed_whenMapping_thenInvalidUUIDFormatMappingErrorThrown() {
        // Setup
        let dto = FeedItemDto(
            feedItemUid: UUID().uuidString,
            categoryUid: UUID().uuidString,
            amount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400,
            ),
            sourceAmount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400,
            ),
            direction: DirectionType.OUT.toString(),
            updatedAt: dateFormatter.string(from: date),
            transactionTime: dateFormatter.string(from: date),
            settlementTime: dateFormatter.string(from: date),
            retryAllocationUntilTime: dateFormatter.string(from: date),
            source: SourceType.MASTER_CARD.toString(),
            sourceSubType: SourceSubType.CHIP_AND_PIN.toString(),
            status: StatusType.SETTLED.toString(),
            transactingApplicationUserUid: UUID().uuidString,
            counterPartyType: CounterPartyType.CUSTOMER.toString(),
            counterPartyName: "Sainsbury's Croydon",
            counterPartySubEntityUid: "not-a-valid-uuid",
            counterPartySubEntityName: "Not provided",
            counterPartySubEntityIdentifier: "identifier",
            counterPartySubEntitySubIdentifier: "sub_identifier",
            exchangeRate: 234123,
            totalFees: 223141,
            totalFeeAmount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            reference: "some-reference",
            country: CountryType.GB.toString(),
            spendingCategory: SpendingCategoryType.SHOPPING.toString(),
            userNote: "submit receipt",
            roundUp: AssociatedFeedRoundUpDto(
                goalCategoryUid: UUID().uuidString,
                amount: CurrencyAndAmountDto(
                    currency: CurrencyType.GBP.toString(),
                    minorUnits: 400,
                )
            ),
            hasAttachment: false,
            hasReceipt: false,
            batchPaymentDetails: nil
        )
        
        let expected = MappingErrors.invalidUUIDFormat
        
        // When, Then and Verify
        XCTAssertThrowsError(try FeedItemMapper.toDomain(from: dto)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    func test_DTOtoDomain_whenAmountMalformed_whenMapping_thenInvalidEmbeddedObjectMappingErrorThrown() {
        // Setup
        let dto = FeedItemDto(
            feedItemUid: UUID().uuidString,
            categoryUid: UUID().uuidString,
            amount: CurrencyAndAmountDto(
                currency: "GBO",
                minorUnits: 400,
            ),
            sourceAmount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400,
            ),
            direction: DirectionType.OUT.toString(),
            updatedAt: dateFormatter.string(from: date),
            transactionTime: dateFormatter.string(from: date),
            settlementTime: dateFormatter.string(from: date),
            retryAllocationUntilTime: dateFormatter.string(from: date),
            source: SourceType.MASTER_CARD.toString(),
            sourceSubType: SourceSubType.CHIP_AND_PIN.toString(),
            status: StatusType.SETTLED.toString(),
            transactingApplicationUserUid: UUID().uuidString,
            counterPartyType: CounterPartyType.CUSTOMER.toString(),
            counterPartyName: "Sainsbury's Croydon",
            counterPartySubEntityUid: UUID().uuidString,
            counterPartySubEntityName: "Not provided",
            counterPartySubEntityIdentifier: "identifier",
            counterPartySubEntitySubIdentifier: "sub_identifier",
            exchangeRate: 234123,
            totalFees: 223141,
            totalFeeAmount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            reference: "some-reference",
            country: CountryType.GB.toString(),
            spendingCategory: SpendingCategoryType.SHOPPING.toString(),
            userNote: "submit receipt",
            roundUp: AssociatedFeedRoundUpDto(
                goalCategoryUid: UUID().uuidString,
                amount: CurrencyAndAmountDto(
                    currency: CurrencyType.GBP.toString(),
                    minorUnits: 400,
                )
            ),
            hasAttachment: false,
            hasReceipt: false,
            batchPaymentDetails: nil
        )
        
        let expected = MappingErrors.invalidEmbeddedObject
        
        // When, Then and Verify
        XCTAssertThrowsError(try FeedItemMapper.toDomain(from: dto)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    func test_DTOtoDomain_whenSourceAmountMalformed_whenMapping_thenInvalidEmbeddedObjectMappingErrorThrown() {
        // Setup
        let dto = FeedItemDto(
            feedItemUid: UUID().uuidString,
            categoryUid: UUID().uuidString,
            amount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400,
            ),
            sourceAmount: CurrencyAndAmountDto(
                currency: "GBO",
                minorUnits: 400,
            ),
            direction: DirectionType.OUT.toString(),
            updatedAt: dateFormatter.string(from: date),
            transactionTime: dateFormatter.string(from: date),
            settlementTime: dateFormatter.string(from: date),
            retryAllocationUntilTime: dateFormatter.string(from: date),
            source: SourceType.MASTER_CARD.toString(),
            sourceSubType: SourceSubType.CHIP_AND_PIN.toString(),
            status: StatusType.SETTLED.toString(),
            transactingApplicationUserUid: UUID().uuidString,
            counterPartyType: CounterPartyType.CUSTOMER.toString(),
            counterPartyName: "Sainsbury's Croydon",
            counterPartySubEntityUid: UUID().uuidString,
            counterPartySubEntityName: "Not provided",
            counterPartySubEntityIdentifier: "identifier",
            counterPartySubEntitySubIdentifier: "sub_identifier",
            exchangeRate: 234123,
            totalFees: 223141,
            totalFeeAmount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            reference: "some-reference",
            country: CountryType.GB.toString(),
            spendingCategory: SpendingCategoryType.SHOPPING.toString(),
            userNote: "submit receipt",
            roundUp: AssociatedFeedRoundUpDto(
                goalCategoryUid: UUID().uuidString,
                amount: CurrencyAndAmountDto(
                    currency: CurrencyType.GBP.toString(),
                    minorUnits: 400,
                )
            ),
            hasAttachment: false,
            hasReceipt: false,
            batchPaymentDetails: nil
        )
        
        let expected = MappingErrors.invalidEmbeddedObject
        
        // When, Then and Verify
        XCTAssertThrowsError(try FeedItemMapper.toDomain(from: dto)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    func test_DTOtoDomain_whenTotalFeeAmountMalformed_whenMapping_thenInvalidEmbeddedObjectMappingErrorThrown() {
        // Setup
        let dto = FeedItemDto(
            feedItemUid: UUID().uuidString,
            categoryUid: UUID().uuidString,
            amount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400,
            ),
            sourceAmount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400,
            ),
            direction: DirectionType.OUT.toString(),
            updatedAt: dateFormatter.string(from: date),
            transactionTime: dateFormatter.string(from: date),
            settlementTime: dateFormatter.string(from: date),
            retryAllocationUntilTime: dateFormatter.string(from: date),
            source: SourceType.MASTER_CARD.toString(),
            sourceSubType: SourceSubType.CHIP_AND_PIN.toString(),
            status: StatusType.SETTLED.toString(),
            transactingApplicationUserUid: UUID().uuidString,
            counterPartyType: CounterPartyType.CUSTOMER.toString(),
            counterPartyName: "Sainsbury's Croydon",
            counterPartySubEntityUid: UUID().uuidString,
            counterPartySubEntityName: "Not provided",
            counterPartySubEntityIdentifier: "identifier",
            counterPartySubEntitySubIdentifier: "sub_identifier",
            exchangeRate: 234123,
            totalFees: 223141,
            totalFeeAmount: CurrencyAndAmountDto(
                currency: "GBO",
                minorUnits: 400
            ),
            reference: "some-reference",
            country: CountryType.GB.toString(),
            spendingCategory: SpendingCategoryType.SHOPPING.toString(),
            userNote: "submit receipt",
            roundUp: AssociatedFeedRoundUpDto(
                goalCategoryUid: UUID().uuidString,
                amount: CurrencyAndAmountDto(
                    currency: CurrencyType.GBP.toString(),
                    minorUnits: 400,
                )
            ),
            hasAttachment: false,
            hasReceipt: false,
            batchPaymentDetails: nil
        )
        
        let expected = MappingErrors.invalidEmbeddedObject
        
        // When, Then and Verify
        XCTAssertThrowsError(try FeedItemMapper.toDomain(from: dto)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    func test_DTOtoDomain_whenDirectionMalformed_whenMapping_thenInvalidEnumTypeMappingErrorThrown() {
        // Setup
        let dto = FeedItemDto(
            feedItemUid: UUID().uuidString,
            categoryUid: UUID().uuidString,
            amount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400,
            ),
            sourceAmount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400,
            ),
            direction: "OT",
            updatedAt: dateFormatter.string(from: date),
            transactionTime: dateFormatter.string(from: date),
            settlementTime: dateFormatter.string(from: date),
            retryAllocationUntilTime: dateFormatter.string(from: date),
            source: SourceType.MASTER_CARD.toString(),
            sourceSubType: SourceSubType.CHIP_AND_PIN.toString(),
            status: StatusType.SETTLED.toString(),
            transactingApplicationUserUid: UUID().uuidString,
            counterPartyType: CounterPartyType.CUSTOMER.toString(),
            counterPartyName: "Sainsbury's Croydon",
            counterPartySubEntityUid: UUID().uuidString,
            counterPartySubEntityName: "Not provided",
            counterPartySubEntityIdentifier: "identifier",
            counterPartySubEntitySubIdentifier: "sub_identifier",
            exchangeRate: 234123,
            totalFees: 223141,
            totalFeeAmount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            reference: "some-reference",
            country: CountryType.GB.toString(),
            spendingCategory: SpendingCategoryType.SHOPPING.toString(),
            userNote: "submit receipt",
            roundUp: AssociatedFeedRoundUpDto(
                goalCategoryUid: UUID().uuidString,
                amount: CurrencyAndAmountDto(
                    currency: CurrencyType.GBP.toString(),
                    minorUnits: 400,
                )
            ),
            hasAttachment: false,
            hasReceipt: false,
            batchPaymentDetails: nil
        )
        
        let expected = MappingErrors.invalidEnumType
        
        // When, Then and Verify
        XCTAssertThrowsError(try FeedItemMapper.toDomain(from: dto)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    func test_DTOtoDomain_whenSourceMalformed_whenMapping_thenInvalidEnumTypeMappingErrorThrown() {
        // Setup
        let dto = FeedItemDto(
            feedItemUid: UUID().uuidString,
            categoryUid: UUID().uuidString,
            amount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400,
            ),
            sourceAmount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400,
            ),
            direction: DirectionType.OUT.toString(),
            updatedAt: dateFormatter.string(from: date),
            transactionTime: dateFormatter.string(from: date),
            settlementTime: dateFormatter.string(from: date),
            retryAllocationUntilTime: dateFormatter.string(from: date),
            source: "MASTER_CRD",
            sourceSubType: SourceSubType.CHIP_AND_PIN.toString(),
            status: StatusType.SETTLED.toString(),
            transactingApplicationUserUid: UUID().uuidString,
            counterPartyType: CounterPartyType.CUSTOMER.toString(),
            counterPartyName: "Sainsbury's Croydon",
            counterPartySubEntityUid: UUID().uuidString,
            counterPartySubEntityName: "Not provided",
            counterPartySubEntityIdentifier: "identifier",
            counterPartySubEntitySubIdentifier: "sub_identifier",
            exchangeRate: 234123,
            totalFees: 223141,
            totalFeeAmount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            reference: "some-reference",
            country: CountryType.GB.toString(),
            spendingCategory: SpendingCategoryType.SHOPPING.toString(),
            userNote: "submit receipt",
            roundUp: AssociatedFeedRoundUpDto(
                goalCategoryUid: UUID().uuidString,
                amount: CurrencyAndAmountDto(
                    currency: CurrencyType.GBP.toString(),
                    minorUnits: 400,
                )
            ),
            hasAttachment: false,
            hasReceipt: false,
            batchPaymentDetails: nil
        )
        
        let expected = MappingErrors.invalidEnumType
        
        // When, Then and Verify
        XCTAssertThrowsError(try FeedItemMapper.toDomain(from: dto)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    func test_DTOtoDomain_whenSourceSubTypeMalformed_whenMapping_thenInvalidEnumTypeMappingErrorThrown() {
        // Setup
        let dto = FeedItemDto(
            feedItemUid: UUID().uuidString,
            categoryUid: UUID().uuidString,
            amount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400,
            ),
            sourceAmount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400,
            ),
            direction: DirectionType.OUT.toString(),
            updatedAt: dateFormatter.string(from: date),
            transactionTime: dateFormatter.string(from: date),
            settlementTime: dateFormatter.string(from: date),
            retryAllocationUntilTime: dateFormatter.string(from: date),
            source: SourceType.MASTER_CARD.toString(),
            sourceSubType: "SourceSubType.CHIP_AND_PIN.toString()",
            status: StatusType.SETTLED.toString(),
            transactingApplicationUserUid: UUID().uuidString,
            counterPartyType: CounterPartyType.CUSTOMER.toString(),
            counterPartyName: "Sainsbury's Croydon",
            counterPartySubEntityUid: UUID().uuidString,
            counterPartySubEntityName: "Not provided",
            counterPartySubEntityIdentifier: "identifier",
            counterPartySubEntitySubIdentifier: "sub_identifier",
            exchangeRate: 234123,
            totalFees: 223141,
            totalFeeAmount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            reference: "some-reference",
            country: CountryType.GB.toString(),
            spendingCategory: SpendingCategoryType.SHOPPING.toString(),
            userNote: "submit receipt",
            roundUp: AssociatedFeedRoundUpDto(
                goalCategoryUid: UUID().uuidString,
                amount: CurrencyAndAmountDto(
                    currency: CurrencyType.GBP.toString(),
                    minorUnits: 400,
                )
            ),
            hasAttachment: false,
            hasReceipt: false,
            batchPaymentDetails: nil
        )
        
        let expected = MappingErrors.invalidEnumType
        
        // When, Then and Verify
        XCTAssertThrowsError(try FeedItemMapper.toDomain(from: dto)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    func test_DTOtoDomain_whenStatusMalformed_whenMapping_thenInvalidEnumTypeMappingErrorThrown() {
        // Setup
        let dto = FeedItemDto(
            feedItemUid: UUID().uuidString,
            categoryUid: UUID().uuidString,
            amount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400,
            ),
            sourceAmount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400,
            ),
            direction: DirectionType.OUT.toString(),
            updatedAt: dateFormatter.string(from: date),
            transactionTime: dateFormatter.string(from: date),
            settlementTime: dateFormatter.string(from: date),
            retryAllocationUntilTime: dateFormatter.string(from: date),
            source: SourceType.MASTER_CARD.toString(),
            sourceSubType: SourceSubType.CHIP_AND_PIN.toString(),
            status: "StatusType.SETTLED.toString()",
            transactingApplicationUserUid: UUID().uuidString,
            counterPartyType: CounterPartyType.CUSTOMER.toString(),
            counterPartyName: "Sainsbury's Croydon",
            counterPartySubEntityUid: UUID().uuidString,
            counterPartySubEntityName: "Not provided",
            counterPartySubEntityIdentifier: "identifier",
            counterPartySubEntitySubIdentifier: "sub_identifier",
            exchangeRate: 234123,
            totalFees: 223141,
            totalFeeAmount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            reference: "some-reference",
            country: CountryType.GB.toString(),
            spendingCategory: SpendingCategoryType.SHOPPING.toString(),
            userNote: "submit receipt",
            roundUp: AssociatedFeedRoundUpDto(
                goalCategoryUid: UUID().uuidString,
                amount: CurrencyAndAmountDto(
                    currency: CurrencyType.GBP.toString(),
                    minorUnits: 400,
                )
            ),
            hasAttachment: false,
            hasReceipt: false,
            batchPaymentDetails: nil
        )
        
        let expected = MappingErrors.invalidEnumType
        
        // When, Then and Verify
        XCTAssertThrowsError(try FeedItemMapper.toDomain(from: dto)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    func test_DTOtoDomain_whenCounterPartyTypeMalformed_whenMapping_thenInvalidEnumTypeMappingErrorThrown() {
        // Setup
        let dto = FeedItemDto(
            feedItemUid: UUID().uuidString,
            categoryUid: UUID().uuidString,
            amount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400,
            ),
            sourceAmount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400,
            ),
            direction: DirectionType.OUT.toString(),
            updatedAt: dateFormatter.string(from: date),
            transactionTime: dateFormatter.string(from: date),
            settlementTime: dateFormatter.string(from: date),
            retryAllocationUntilTime: dateFormatter.string(from: date),
            source: SourceType.MASTER_CARD.toString(),
            sourceSubType: SourceSubType.CHIP_AND_PIN.toString(),
            status: StatusType.SETTLED.toString(),
            transactingApplicationUserUid: UUID().uuidString,
            counterPartyType: "CounterPartyType.CUSTOMER.toString()",
            counterPartyName: "Sainsbury's Croydon",
            counterPartySubEntityUid: UUID().uuidString,
            counterPartySubEntityName: "Not provided",
            counterPartySubEntityIdentifier: "identifier",
            counterPartySubEntitySubIdentifier: "sub_identifier",
            exchangeRate: 234123,
            totalFees: 223141,
            totalFeeAmount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            reference: "some-reference",
            country: CountryType.GB.toString(),
            spendingCategory: SpendingCategoryType.SHOPPING.toString(),
            userNote: "submit receipt",
            roundUp: AssociatedFeedRoundUpDto(
                goalCategoryUid: UUID().uuidString,
                amount: CurrencyAndAmountDto(
                    currency: CurrencyType.GBP.toString(),
                    minorUnits: 400,
                )
            ),
            hasAttachment: false,
            hasReceipt: false,
            batchPaymentDetails: nil
        )
        
        let expected = MappingErrors.invalidEnumType
        
        // When, Then and Verify
        XCTAssertThrowsError(try FeedItemMapper.toDomain(from: dto)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    func test_DTOtoDomain_whenCountryTypeMalformed_whenMapping_thenInvalidEnumTypeMappingErrorThrown() {
        // Setup
        let dto = FeedItemDto(
            feedItemUid: UUID().uuidString,
            categoryUid: UUID().uuidString,
            amount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400,
            ),
            sourceAmount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400,
            ),
            direction: DirectionType.OUT.toString(),
            updatedAt: dateFormatter.string(from: date),
            transactionTime: dateFormatter.string(from: date),
            settlementTime: dateFormatter.string(from: date),
            retryAllocationUntilTime: dateFormatter.string(from: date),
            source: SourceType.MASTER_CARD.toString(),
            sourceSubType: SourceSubType.CHIP_AND_PIN.toString(),
            status: StatusType.SETTLED.toString(),
            transactingApplicationUserUid: UUID().uuidString,
            counterPartyType: CounterPartyType.CUSTOMER.toString(),
            counterPartyName: "Sainsbury's Croydon",
            counterPartySubEntityUid: UUID().uuidString,
            counterPartySubEntityName: "Not provided",
            counterPartySubEntityIdentifier: "identifier",
            counterPartySubEntitySubIdentifier: "sub_identifier",
            exchangeRate: 234123,
            totalFees: 223141,
            totalFeeAmount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            reference: "some-reference",
            country: "CountryType.GB.toString()",
            spendingCategory: SpendingCategoryType.SHOPPING.toString(),
            userNote: "submit receipt",
            roundUp: AssociatedFeedRoundUpDto(
                goalCategoryUid: UUID().uuidString,
                amount: CurrencyAndAmountDto(
                    currency: CurrencyType.GBP.toString(),
                    minorUnits: 400,
                )
            ),
            hasAttachment: false,
            hasReceipt: false,
            batchPaymentDetails: nil
        )
        
        let expected = MappingErrors.invalidEnumType
        
        // When, Then and Verify
        XCTAssertThrowsError(try FeedItemMapper.toDomain(from: dto)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    func test_DTOtoDomain_whenSpendingCategoryTypeMalformed_whenMapping_thenInvalidEnumTypeMappingErrorThrown() {
        // Setup
        let dto = FeedItemDto(
            feedItemUid: UUID().uuidString,
            categoryUid: UUID().uuidString,
            amount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400,
            ),
            sourceAmount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400,
            ),
            direction: DirectionType.OUT.toString(),
            updatedAt: dateFormatter.string(from: date),
            transactionTime: dateFormatter.string(from: date),
            settlementTime: dateFormatter.string(from: date),
            retryAllocationUntilTime: dateFormatter.string(from: date),
            source: SourceType.MASTER_CARD.toString(),
            sourceSubType: SourceSubType.CHIP_AND_PIN.toString(),
            status: StatusType.SETTLED.toString(),
            transactingApplicationUserUid: UUID().uuidString,
            counterPartyType: CounterPartyType.CUSTOMER.toString(),
            counterPartyName: "Sainsbury's Croydon",
            counterPartySubEntityUid: UUID().uuidString,
            counterPartySubEntityName: "Not provided",
            counterPartySubEntityIdentifier: "identifier",
            counterPartySubEntitySubIdentifier: "sub_identifier",
            exchangeRate: 234123,
            totalFees: 223141,
            totalFeeAmount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            reference: "some-reference",
            country: CountryType.GB.toString(),
            spendingCategory: "SpendingCategoryType.SHOPPING.toString()",
            userNote: "submit receipt",
            roundUp: AssociatedFeedRoundUpDto(
                goalCategoryUid: UUID().uuidString,
                amount: CurrencyAndAmountDto(
                    currency: CurrencyType.GBP.toString(),
                    minorUnits: 400,
                )
            ),
            hasAttachment: false,
            hasReceipt: false,
            batchPaymentDetails: nil
        )
        
        let expected = MappingErrors.invalidEnumType
        
        // When, Then and Verify
        XCTAssertThrowsError(try FeedItemMapper.toDomain(from: dto)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    func test_DTOtoDomain_whenUpdatedAtMalformed_whenMapping_thenInvalidDateFormatMappingErrorThrown() {
        // Setup
        let dto = FeedItemDto(
            feedItemUid: UUID().uuidString,
            categoryUid: UUID().uuidString,
            amount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400,
            ),
            sourceAmount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400,
            ),
            direction: DirectionType.OUT.toString(),
            updatedAt: "1980-12-12",
            transactionTime: dateFormatter.string(from: date),
            settlementTime: dateFormatter.string(from: date),
            retryAllocationUntilTime: dateFormatter.string(from: date),
            source: SourceType.MASTER_CARD.toString(),
            sourceSubType: SourceSubType.CHIP_AND_PIN.toString(),
            status: StatusType.SETTLED.toString(),
            transactingApplicationUserUid: UUID().uuidString,
            counterPartyType: CounterPartyType.CUSTOMER.toString(),
            counterPartyName: "Sainsbury's Croydon",
            counterPartySubEntityUid: UUID().uuidString,
            counterPartySubEntityName: "Not provided",
            counterPartySubEntityIdentifier: "identifier",
            counterPartySubEntitySubIdentifier: "sub_identifier",
            exchangeRate: 234123,
            totalFees: 223141,
            totalFeeAmount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            reference: "some-reference",
            country: CountryType.GB.toString(),
            spendingCategory: SpendingCategoryType.SHOPPING.toString(),
            userNote: "submit receipt",
            roundUp: AssociatedFeedRoundUpDto(
                goalCategoryUid: UUID().uuidString,
                amount: CurrencyAndAmountDto(
                    currency: CurrencyType.GBP.toString(),
                    minorUnits: 400,
                )
            ),
            hasAttachment: false,
            hasReceipt: false,
            batchPaymentDetails: nil
        )
        
        let expected = MappingErrors.invalidDateFormat
        
        // When, Then and Verify
        XCTAssertThrowsError(try FeedItemMapper.toDomain(from: dto)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    func test_DTOtoDomain_whenTransactionTimeMalformed_whenMapping_thenInvalidDateFormatMappingErrorThrown() {
        // Setup
        let dto = FeedItemDto(
            feedItemUid: UUID().uuidString,
            categoryUid: UUID().uuidString,
            amount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400,
            ),
            sourceAmount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400,
            ),
            direction: DirectionType.OUT.toString(),
            updatedAt: dateFormatter.string(from: date),
            transactionTime: "1980-12-12",
            settlementTime: dateFormatter.string(from: date),
            retryAllocationUntilTime: dateFormatter.string(from: date),
            source: SourceType.MASTER_CARD.toString(),
            sourceSubType: SourceSubType.CHIP_AND_PIN.toString(),
            status: StatusType.SETTLED.toString(),
            transactingApplicationUserUid: UUID().uuidString,
            counterPartyType: CounterPartyType.CUSTOMER.toString(),
            counterPartyName: "Sainsbury's Croydon",
            counterPartySubEntityUid: UUID().uuidString,
            counterPartySubEntityName: "Not provided",
            counterPartySubEntityIdentifier: "identifier",
            counterPartySubEntitySubIdentifier: "sub_identifier",
            exchangeRate: 234123,
            totalFees: 223141,
            totalFeeAmount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            reference: "some-reference",
            country: CountryType.GB.toString(),
            spendingCategory: SpendingCategoryType.SHOPPING.toString(),
            userNote: "submit receipt",
            roundUp: AssociatedFeedRoundUpDto(
                goalCategoryUid: UUID().uuidString,
                amount: CurrencyAndAmountDto(
                    currency: CurrencyType.GBP.toString(),
                    minorUnits: 400,
                )
            ),
            hasAttachment: false,
            hasReceipt: false,
            batchPaymentDetails: nil
        )
        
        let expected = MappingErrors.invalidDateFormat
        
        // When, Then and Verify
        XCTAssertThrowsError(try FeedItemMapper.toDomain(from: dto)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    func test_DTOtoDomain_whenSettlementTimeMalformed_whenMapping_thenInvalidDateFormatMappingErrorThrown() {
        // Setup
        let dto = FeedItemDto(
            feedItemUid: UUID().uuidString,
            categoryUid: UUID().uuidString,
            amount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400,
            ),
            sourceAmount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400,
            ),
            direction: DirectionType.OUT.toString(),
            updatedAt: dateFormatter.string(from: date),
            transactionTime: dateFormatter.string(from: date),
            settlementTime: "1980-12-12",
            retryAllocationUntilTime: dateFormatter.string(from: date),
            source: SourceType.MASTER_CARD.toString(),
            sourceSubType: SourceSubType.CHIP_AND_PIN.toString(),
            status: StatusType.SETTLED.toString(),
            transactingApplicationUserUid: UUID().uuidString,
            counterPartyType: CounterPartyType.CUSTOMER.toString(),
            counterPartyName: "Sainsbury's Croydon",
            counterPartySubEntityUid: UUID().uuidString,
            counterPartySubEntityName: "Not provided",
            counterPartySubEntityIdentifier: "identifier",
            counterPartySubEntitySubIdentifier: "sub_identifier",
            exchangeRate: 234123,
            totalFees: 223141,
            totalFeeAmount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            reference: "some-reference",
            country: CountryType.GB.toString(),
            spendingCategory: SpendingCategoryType.SHOPPING.toString(),
            userNote: "submit receipt",
            roundUp: AssociatedFeedRoundUpDto(
                goalCategoryUid: UUID().uuidString,
                amount: CurrencyAndAmountDto(
                    currency: CurrencyType.GBP.toString(),
                    minorUnits: 400,
                )
            ),
            hasAttachment: false,
            hasReceipt: false,
            batchPaymentDetails: nil
        )
        
        let expected = MappingErrors.invalidDateFormat
        
        // When, Then and Verify
        XCTAssertThrowsError(try FeedItemMapper.toDomain(from: dto)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    func test_DTOtoDomain_whenRetryAllocationUntilTimeMalformed_whenMapping_thenInvalidDateFormatMappingErrorThrown() {
        // Setup
        let dto = FeedItemDto(
            feedItemUid: UUID().uuidString,
            categoryUid: UUID().uuidString,
            amount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400,
            ),
            sourceAmount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400,
            ),
            direction: DirectionType.OUT.toString(),
            updatedAt: dateFormatter.string(from: date),
            transactionTime: dateFormatter.string(from: date),
            settlementTime: dateFormatter.string(from: date),
            retryAllocationUntilTime: "1980-12-12",
            source: SourceType.MASTER_CARD.toString(),
            sourceSubType: SourceSubType.CHIP_AND_PIN.toString(),
            status: StatusType.SETTLED.toString(),
            transactingApplicationUserUid: UUID().uuidString,
            counterPartyType: CounterPartyType.CUSTOMER.toString(),
            counterPartyName: "Sainsbury's Croydon",
            counterPartySubEntityUid: UUID().uuidString,
            counterPartySubEntityName: "Not provided",
            counterPartySubEntityIdentifier: "identifier",
            counterPartySubEntitySubIdentifier: "sub_identifier",
            exchangeRate: 234123,
            totalFees: 223141,
            totalFeeAmount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            reference: "some-reference",
            country: CountryType.GB.toString(),
            spendingCategory: SpendingCategoryType.SHOPPING.toString(),
            userNote: "submit receipt",
            roundUp: AssociatedFeedRoundUpDto(
                goalCategoryUid: UUID().uuidString,
                amount: CurrencyAndAmountDto(
                    currency: CurrencyType.GBP.toString(),
                    minorUnits: 400,
                )
            ),
            hasAttachment: false,
            hasReceipt: false,
            batchPaymentDetails: nil
        )
        
        let expected = MappingErrors.invalidDateFormat
        
        // When, Then and Verify
        XCTAssertThrowsError(try FeedItemMapper.toDomain(from: dto)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
        // TODO: Given malformed roundUp, when Mapping, then MappingErrors.invalidEmbeddedObject is thrown
    func test_DTOtoDomain_whenRoundUpMalformed_whenMapping_thenInvalidEmbeddedObjectMappingErrorThrown() {
        // Setup
        let dto = FeedItemDto(
            feedItemUid: UUID().uuidString,
            categoryUid: UUID().uuidString,
            amount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400,
            ),
            sourceAmount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400,
            ),
            direction: DirectionType.OUT.toString(),
            updatedAt: dateFormatter.string(from: date),
            transactionTime: dateFormatter.string(from: date),
            settlementTime: dateFormatter.string(from: date),
            retryAllocationUntilTime: dateFormatter.string(from: date),
            source: SourceType.MASTER_CARD.toString(),
            sourceSubType: SourceSubType.CHIP_AND_PIN.toString(),
            status: StatusType.SETTLED.toString(),
            transactingApplicationUserUid: UUID().uuidString,
            counterPartyType: CounterPartyType.CUSTOMER.toString(),
            counterPartyName: "Sainsbury's Croydon",
            counterPartySubEntityUid: UUID().uuidString,
            counterPartySubEntityName: "Not provided",
            counterPartySubEntityIdentifier: "identifier",
            counterPartySubEntitySubIdentifier: "sub_identifier",
            exchangeRate: 234123,
            totalFees: 223141,
            totalFeeAmount: CurrencyAndAmountDto(
                currency: CurrencyType.GBP.toString(),
                minorUnits: 400
            ),
            reference: "some-reference",
            country: CountryType.GB.toString(),
            spendingCategory: SpendingCategoryType.SHOPPING.toString(),
            userNote: "submit receipt",
            roundUp: AssociatedFeedRoundUpDto(
                goalCategoryUid: UUID().uuidString,
                amount: CurrencyAndAmountDto(
                    currency: "GBO",
                    minorUnits: 400,
                )
            ),
            hasAttachment: false,
            hasReceipt: false,
            batchPaymentDetails: nil
        )
        
        let expected = MappingErrors.invalidEmbeddedObject
        
        // When, Then and Verify
        XCTAssertThrowsError(try FeedItemMapper.toDomain(from: dto)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    // Batch DTO to Domain
    
    func test_BatchDTOtoDomain_withValidParams_whenMapping_thenReturnsExpectedDomainObjectArray() {
        let dtos = [
            FeedItemDto(
                feedItemUid: UUID().uuidString,
                categoryUid: UUID().uuidString,
                amount: CurrencyAndAmountDto(
                    currency: CurrencyType.GBP.toString(),
                    minorUnits: 400,
                ),
                sourceAmount: CurrencyAndAmountDto(
                    currency: CurrencyType.GBP.toString(),
                    minorUnits: 400,
                ),
                direction: DirectionType.OUT.toString(),
                updatedAt: dateFormatter.string(from: date),
                transactionTime: dateFormatter.string(from: date),
                settlementTime: dateFormatter.string(from: date),
                retryAllocationUntilTime: dateFormatter.string(from: date),
                source: SourceType.MASTER_CARD.toString(),
                sourceSubType: SourceSubType.CHIP_AND_PIN.toString(),
                status: StatusType.SETTLED.toString(),
                transactingApplicationUserUid: UUID().uuidString,
                counterPartyType: CounterPartyType.CUSTOMER.toString(),
                counterPartyName: "Sainsbury's Croydon",
                counterPartySubEntityUid: UUID().uuidString,
                counterPartySubEntityName: "Not provided",
                counterPartySubEntityIdentifier: "identifier",
                counterPartySubEntitySubIdentifier: "sub_identifier",
                exchangeRate: 234123,
                totalFees: 223141,
                totalFeeAmount: CurrencyAndAmountDto(
                    currency: CurrencyType.GBP.toString(),
                    minorUnits: 400
                ),
                reference: "some-reference",
                country: CountryType.GB.toString(),
                spendingCategory: SpendingCategoryType.SHOPPING.toString(),
                userNote: "submit receipt",
                roundUp: AssociatedFeedRoundUpDto(
                    goalCategoryUid: UUID().uuidString,
                    amount: CurrencyAndAmountDto(
                        currency: CurrencyType.GBP.toString(),
                        minorUnits: 400,
                    )
                ),
                hasAttachment: false,
                hasReceipt: false,
                batchPaymentDetails: nil
            ),
            FeedItemDto(
                feedItemUid: UUID().uuidString,
                categoryUid: UUID().uuidString,
                amount: CurrencyAndAmountDto(
                    currency: CurrencyType.GBP.toString(),
                    minorUnits: 400,
                ),
                sourceAmount: CurrencyAndAmountDto(
                    currency: CurrencyType.GBP.toString(),
                    minorUnits: 400,
                ),
                direction: DirectionType.OUT.toString(),
                updatedAt: dateFormatter.string(from: date),
                transactionTime: dateFormatter.string(from: date),
                settlementTime: dateFormatter.string(from: date),
                retryAllocationUntilTime: dateFormatter.string(from: date),
                source: SourceType.MASTER_CARD.toString(),
                sourceSubType: SourceSubType.CHIP_AND_PIN.toString(),
                status: StatusType.SETTLED.toString(),
                transactingApplicationUserUid: UUID().uuidString,
                counterPartyType: CounterPartyType.CUSTOMER.toString(),
                counterPartyName: "Sainsbury's Newport",
                counterPartySubEntityUid: UUID().uuidString,
                counterPartySubEntityName: "Not provided",
                counterPartySubEntityIdentifier: "identifier",
                counterPartySubEntitySubIdentifier: "sub_identifier",
                exchangeRate: 234123,
                totalFees: 223141,
                totalFeeAmount: CurrencyAndAmountDto(
                    currency: CurrencyType.GBP.toString(),
                    minorUnits: 400
                ),
                reference: "some-reference",
                country: CountryType.GB.toString(),
                spendingCategory: SpendingCategoryType.SHOPPING.toString(),
                userNote: "submit receipt",
                roundUp: AssociatedFeedRoundUpDto(
                    goalCategoryUid: UUID().uuidString,
                    amount: CurrencyAndAmountDto(
                        currency: CurrencyType.GBP.toString(),
                        minorUnits: 400,
                    )
                ),
                hasAttachment: false,
                hasReceipt: false,
                batchPaymentDetails: nil
            )
       ]
        
        var expectedList: [FeedItem] = []
        
        for dto in dtos {
            expectedList.append(FeedItem(
                feedItemUid: UUID(uuidString: dto.feedItemUid)!,
                categoryUid: UUID(uuidString: dto.categoryUid)!,
                amount: CurrencyAndAmount(
                    currency: CurrencyType.from(string: dto.amount.currency)!,
                    minorUnits: dto.amount.minorUnits
                ),
                sourceAmount: CurrencyAndAmount(
                    currency: CurrencyType.from(string: dto.sourceAmount.currency)!,
                    minorUnits: dto.amount.minorUnits
                ),
                direction: DirectionType.from(string: dto.direction)!,
                updatedAt: dateFormatter.date(from: dto.updatedAt)!,
                transactionTime: dateFormatter.date(from: dto.transactionTime)!,
                settlementTime: dateFormatter.date(from: dto.settlementTime)!,
                retryAllocationUntilTime: dateFormatter.date(from: dto.retryAllocationUntilTime)!,
                source: SourceType.from(string: dto.source)!,
                sourceSubType: SourceSubType.from(string: dto.sourceSubType)!,
                status: StatusType.from(string: dto.status)!,
                transactingApplicationUserUid: UUID(uuidString: dto.transactingApplicationUserUid)!,
                counterPartyType: CounterPartyType.from(string: dto.counterPartyType)!,
                counterPartyName: dto.counterPartyName,
                counterPartySubEntityUid: UUID(uuidString: dto.counterPartySubEntityUid)!,
                counterPartySubEntityName: dto.counterPartySubEntityName,
                counterPartySubEntityIdentifier: dto.counterPartySubEntityIdentifier,
                counterPartySubEntitySubIdentifier: dto.counterPartySubEntitySubIdentifier,
                exchangeRate: dto.exchangeRate,
                totalFees: dto.totalFees,
                totalFeeAmount: CurrencyAndAmount(
                    currency: CurrencyType.from(string: dto.totalFeeAmount!.currency)!,
                    minorUnits: dto.totalFeeAmount!.minorUnits
                ),
                reference: dto.reference,
                country: CountryType.from(string: dto.country)!,
                spendingCategory: SpendingCategoryType.from(string: dto.spendingCategory)!,
                userNote: dto.userNote,
                roundUp: AssociatedFeedRoundUp(
                    goalCategoryUid: UUID(uuidString: dto.roundUp!.goalCategoryUid)!,
                    amount: CurrencyAndAmount(
                        currency: CurrencyType.from(string: dto.roundUp!.amount.currency)!,
                        minorUnits: dto.roundUp!.amount.minorUnits,
                    )
                ),
                hasAttachment: dto.hasAttachment,
                hasReceipt: dto.hasReceipt,
                batchPaymentDetails: nil
            ))
        }
        
        // When
        let actual = try? FeedItemMapper.toDomain(from: dtos)
        
        // Then and Verify
        XCTAssertEqual(actual?.count, expectedList.count)
        
        for i in 0..<expectedList.count {
            XCTAssertEqual(actual?[i].feedItemUid, expectedList[i].feedItemUid)
            XCTAssertEqual(actual?[i].categoryUid, expectedList[i].categoryUid)
            XCTAssertEqual(actual?[i].amount.currency, expectedList[i].amount.currency)
            XCTAssertEqual(actual?[i].amount.minorUnits, expectedList[i].amount.minorUnits)
            XCTAssertEqual(actual?[i].sourceAmount.currency, expectedList[i].sourceAmount.currency)
            XCTAssertEqual(actual?[i].sourceAmount.minorUnits, expectedList[i].sourceAmount.minorUnits)
            XCTAssertEqual(actual?[i].direction, expectedList[i].direction)
            XCTAssertEqual(actual?[i].updatedAt, expectedList[i].updatedAt)
            XCTAssertEqual(actual?[i].transactionTime, expectedList[i].transactionTime)
            XCTAssertEqual(actual?[i].settlementTime, expectedList[i].settlementTime)
            XCTAssertEqual(actual?[i].retryAllocationUntilTime, expectedList[i].retryAllocationUntilTime)
            XCTAssertEqual(actual?[i].source, expectedList[i].source)
            XCTAssertEqual(actual?[i].sourceSubType, expectedList[i].sourceSubType)
            XCTAssertEqual(actual?[i].status, expectedList[i].status)
            XCTAssertEqual(actual?[i].transactingApplicationUserUid, expectedList[i].transactingApplicationUserUid)
            XCTAssertEqual(actual?[i].counterPartyType, expectedList[i].counterPartyType)
            XCTAssertEqual(actual?[i].counterPartyName, expectedList[i].counterPartyName)
            XCTAssertEqual(actual?[i].counterPartySubEntityUid, expectedList[i].counterPartySubEntityUid)
            XCTAssertEqual(actual?[i].counterPartySubEntityName, expectedList[i].counterPartySubEntityName)
            XCTAssertEqual(actual?[i].counterPartySubEntityIdentifier, expectedList[i].counterPartySubEntityIdentifier)
            XCTAssertEqual(actual?[i].counterPartySubEntitySubIdentifier, expectedList[i].counterPartySubEntitySubIdentifier)
            XCTAssertEqual(actual?[i].exchangeRate, expectedList[i].exchangeRate)
            XCTAssertEqual(actual?[i].totalFees, expectedList[i].totalFees)
            XCTAssertEqual(actual?[i].totalFeeAmount?.currency, expectedList[i].totalFeeAmount?.currency)
            XCTAssertEqual(actual?[i].totalFeeAmount?.minorUnits, expectedList[i].totalFeeAmount?.minorUnits)
            XCTAssertEqual(actual?[i].reference, expectedList[i].reference)
            XCTAssertEqual(actual?[i].hasAttachment, expectedList[i].hasAttachment)
            XCTAssertEqual(actual?[i].hasReceipt, expectedList[i].hasReceipt)
            XCTAssertEqual(actual?[i].batchPaymentDetails, expectedList[i].batchPaymentDetails)
        }
    }
    
    // Persistence Store to Domain
    
    func test_PersistenceToDomain_givenValidParams_whenMapping_thenExpectedDomainObjectReturned() {
        // Setup
        let expected = FeedItem(
            feedItemUid: UUID(),
            categoryUid: UUID(),
            amount: CurrencyAndAmount(
                currency: CurrencyType.GBP,
                minorUnits: 400
            ),
            sourceAmount: CurrencyAndAmount(
                currency: CurrencyType.GBP,
                minorUnits: 400
            ),
            direction: DirectionType.OUT,
            updatedAt: date,
            transactionTime: date,
            settlementTime: date,
            retryAllocationUntilTime: date,
            source: SourceType.MASTER_CARD,
            sourceSubType: SourceSubType.CONTACTLESS,
            status: StatusType.SETTLED,
            transactingApplicationUserUid: UUID(),
            counterPartyType: CounterPartyType.CUSTOMER,
            counterPartyName: "Sainsbury's Croydon",
            counterPartySubEntityUid: UUID(),
            counterPartySubEntityName: "",
            counterPartySubEntityIdentifier: "",
            counterPartySubEntitySubIdentifier: "",
            exchangeRate: 41000,
            totalFees: 41000,
            totalFeeAmount: CurrencyAndAmount(
                currency: CurrencyType.GBP,
                minorUnits: 400
            ),
            reference: "",
            country: CountryType.GB,
            spendingCategory: SpendingCategoryType.OTHER,
            userNote: "Add to receipts",
            roundUp: AssociatedFeedRoundUp(
                goalCategoryUid: UUID(),
                amount: CurrencyAndAmount(
                    currency: CurrencyType.GBP,
                    minorUnits: 400
                )
            ),
            hasAttachment: false,
            hasReceipt: false,
            batchPaymentDetails: nil
        )
        
        let pso = RealmFeedItem(
            feedItemUid: expected.feedItemUid,
            categoryUid: expected.categoryUid,
            amount: RealmCurrencyAndAmount(
                currency: expected.amount.currency.rawValue,
                minorUnits: expected.amount.minorUnits
            ),
            sourceAmount: RealmCurrencyAndAmount(
                currency: expected.sourceAmount.currency.rawValue,
                minorUnits: expected.sourceAmount.minorUnits
            ),
            direction: expected.direction.rawValue,
            updatedAt: expected.updatedAt,
            transactionTime: expected.transactionTime,
            settlementTime: expected.settlementTime,
            retryAllocationUntilTime: expected.retryAllocationUntilTime,
            source: expected.source.rawValue,
            sourceSubType: expected.sourceSubType.rawValue,
            status: expected.status.rawValue,
            transactingApplicationuserUid: expected.transactingApplicationUserUid,
            counterPartyType: expected.counterPartyType.rawValue,
            counterPartyName: expected.counterPartyName,
            counterPartySubEntityUid: expected.counterPartySubEntityUid,
            counterPartySubEntityName: expected.counterPartySubEntityName,
            counterPartySubEntityIdentifier: expected.counterPartySubEntityIdentifier,
            counterPartySubEntitySubIdentifier: expected.counterPartySubEntitySubIdentifier,
            exchangeRate: expected.exchangeRate,
            totalFees: expected.totalFees,
            totalFeeAmount: RealmCurrencyAndAmount(
                currency: expected.totalFeeAmount!.currency.rawValue,
                minorUnits: expected.totalFeeAmount!.minorUnits
            ),
            reference: expected.reference,
            country: expected.country.rawValue,
            spendingCategory: expected.spendingCategory.rawValue,
            userNote: expected.userNote,
            hasAttachement: expected.hasAttachment,
            hasReceipt: expected.hasReceipt
        )
        
        // When
        let actual = try? FeedItemMapper.toDomain(from: pso)
        
        // When and Then
        XCTAssertEqual(actual?.feedItemUid, expected.feedItemUid)
        XCTAssertEqual(actual?.categoryUid, expected.categoryUid)
        XCTAssertEqual(actual?.amount.currency, expected.amount.currency)
        XCTAssertEqual(actual?.amount.minorUnits, expected.amount.minorUnits)
        XCTAssertEqual(actual?.sourceAmount.currency, expected.sourceAmount.currency)
        XCTAssertEqual(actual?.sourceAmount.minorUnits, expected.sourceAmount.minorUnits)
        XCTAssertEqual(actual?.direction, expected.direction)
        XCTAssertEqual(actual?.updatedAt, expected.updatedAt)
        XCTAssertEqual(actual?.transactionTime, expected.transactionTime)
        XCTAssertEqual(actual?.settlementTime, expected.settlementTime)
        XCTAssertEqual(actual?.retryAllocationUntilTime, expected.retryAllocationUntilTime)
        XCTAssertEqual(actual?.source, expected.source)
        XCTAssertEqual(actual?.sourceSubType, expected.sourceSubType)
        XCTAssertEqual(actual?.status, expected.status)
        XCTAssertEqual(actual?.transactingApplicationUserUid, expected.transactingApplicationUserUid)
        XCTAssertEqual(actual?.counterPartyType, expected.counterPartyType)
        XCTAssertEqual(actual?.counterPartyName, expected.counterPartyName)
        XCTAssertEqual(actual?.counterPartySubEntityUid, expected.counterPartySubEntityUid)
        XCTAssertEqual(actual?.counterPartySubEntityName, expected.counterPartySubEntityName)
        XCTAssertEqual(actual?.counterPartySubEntityIdentifier, expected.counterPartySubEntityIdentifier)
        XCTAssertEqual(actual?.counterPartySubEntitySubIdentifier, expected.counterPartySubEntitySubIdentifier)
        XCTAssertEqual(actual?.exchangeRate, expected.exchangeRate)
        XCTAssertEqual(actual?.totalFees, expected.totalFees)
        XCTAssertEqual(actual?.totalFeeAmount?.currency, expected.totalFeeAmount?.currency)
        XCTAssertEqual(actual?.totalFeeAmount?.minorUnits, expected.totalFeeAmount?.minorUnits)
        XCTAssertEqual(actual?.reference, expected.reference)
        XCTAssertEqual(actual?.hasAttachment, expected.hasAttachment)
        XCTAssertEqual(actual?.hasReceipt, expected.hasReceipt)
        XCTAssertEqual(actual?.batchPaymentDetails, expected.batchPaymentDetails)
    }
    
    func test_PersistenceToDomain_givenMalformedDirectionType_whenMapping_thenInvalidEnumTypeMappingErrorsThrown() {
        // Setup
        let expected = MappingErrors.invalidEnumType
        
        let pso = RealmFeedItem(
            feedItemUid: UUID(),
            categoryUid: UUID(),
            amount: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            sourceAmount: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            direction: -1,
            updatedAt: date,
            transactionTime: date,
            settlementTime: date,
            retryAllocationUntilTime: date,
            source: SourceType.MASTER_CARD.rawValue,
            sourceSubType: SourceSubType.ANDROID_PAY.rawValue,
            status: StatusType.SETTLED.rawValue,
            transactingApplicationuserUid: UUID(),
            counterPartyType: CounterPartyType.CUSTOMER.rawValue,
            counterPartyName: "Sainsbury's Croydon",
            counterPartySubEntityUid: UUID(),
            counterPartySubEntityName: "",
            counterPartySubEntityIdentifier: "",
            counterPartySubEntitySubIdentifier: "",
            exchangeRate: 40120,
            totalFees: 40120,
            totalFeeAmount: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            reference: "Apply to Reference",
            country: CountryType.GB.rawValue,
            spendingCategory: SpendingCategoryType.OTHER.rawValue,
            userNote: "Apply to Receipts",
            hasAttachement: false,
            hasReceipt: false
        )
        
        // When, Then and Verify
        XCTAssertThrowsError(try FeedItemMapper.toDomain(from: pso)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    func test_PersistenceToDomain_givenMalformedSourceType_whenMapping_thenInvalidEnumTypeMappingErrorsThrown() {
        // Setup
        let expected = MappingErrors.invalidEnumType
        
        let pso = RealmFeedItem(
            feedItemUid: UUID(),
            categoryUid: UUID(),
            amount: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            sourceAmount: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            direction: DirectionType.OUT.rawValue,
            updatedAt: date,
            transactionTime: date,
            settlementTime: date,
            retryAllocationUntilTime: date,
            source: -1,
            sourceSubType: SourceSubType.ANDROID_PAY.rawValue,
            status: StatusType.SETTLED.rawValue,
            transactingApplicationuserUid: UUID(),
            counterPartyType: CounterPartyType.CUSTOMER.rawValue,
            counterPartyName: "Sainsbury's Croydon",
            counterPartySubEntityUid: UUID(),
            counterPartySubEntityName: "",
            counterPartySubEntityIdentifier: "",
            counterPartySubEntitySubIdentifier: "",
            exchangeRate: 40120,
            totalFees: 40120,
            totalFeeAmount: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            reference: "Apply to Reference",
            country: CountryType.GB.rawValue,
            spendingCategory: SpendingCategoryType.OTHER.rawValue,
            userNote: "Apply to Receipts",
            hasAttachement: false,
            hasReceipt: false
        )
        
        // When, Then and Verify
        XCTAssertThrowsError(try FeedItemMapper.toDomain(from: pso)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    func test_PersistenceToDomain_givenMalformedSourceSubType_whenMapping_thenInvalidEnumTypeMappingErrorsThrown() {
        // Setup
        let expected = MappingErrors.invalidEnumType
        
        let pso = RealmFeedItem(
            feedItemUid: UUID(),
            categoryUid: UUID(),
            amount: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            sourceAmount: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            direction: DirectionType.OUT.rawValue,
            updatedAt: date,
            transactionTime: date,
            settlementTime: date,
            retryAllocationUntilTime: date,
            source: SourceType.MASTER_CARD.rawValue,
            sourceSubType: -1,
            status: StatusType.SETTLED.rawValue,
            transactingApplicationuserUid: UUID(),
            counterPartyType: CounterPartyType.CUSTOMER.rawValue,
            counterPartyName: "Sainsbury's Croydon",
            counterPartySubEntityUid: UUID(),
            counterPartySubEntityName: "",
            counterPartySubEntityIdentifier: "",
            counterPartySubEntitySubIdentifier: "",
            exchangeRate: 40120,
            totalFees: 40120,
            totalFeeAmount: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            reference: "Apply to Reference",
            country: CountryType.GB.rawValue,
            spendingCategory: SpendingCategoryType.OTHER.rawValue,
            userNote: "Apply to Receipts",
            hasAttachement: false,
            hasReceipt: false
        )
        
        // When, Then and Verify
        XCTAssertThrowsError(try FeedItemMapper.toDomain(from: pso)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    func test_PersistenceToDomain_givenMalformedStatusType_whenMapping_thenInvalidEnumTypeMappingErrorsThrown() {
        // Setup
        let expected = MappingErrors.invalidEnumType
        
        let pso = RealmFeedItem(
            feedItemUid: UUID(),
            categoryUid: UUID(),
            amount: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            sourceAmount: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            direction: DirectionType.OUT.rawValue,
            updatedAt: date,
            transactionTime: date,
            settlementTime: date,
            retryAllocationUntilTime: date,
            source: SourceType.MASTER_CARD.rawValue,
            sourceSubType: SourceSubType.ANDROID_PAY.rawValue,
            status: -1,
            transactingApplicationuserUid: UUID(),
            counterPartyType: CounterPartyType.CUSTOMER.rawValue,
            counterPartyName: "Sainsbury's Croydon",
            counterPartySubEntityUid: UUID(),
            counterPartySubEntityName: "",
            counterPartySubEntityIdentifier: "",
            counterPartySubEntitySubIdentifier: "",
            exchangeRate: 40120,
            totalFees: 40120,
            totalFeeAmount: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            reference: "Apply to Reference",
            country: CountryType.GB.rawValue,
            spendingCategory: SpendingCategoryType.OTHER.rawValue,
            userNote: "Apply to Receipts",
            hasAttachement: false,
            hasReceipt: false
        )
        
        // When, Then and Verify
        XCTAssertThrowsError(try FeedItemMapper.toDomain(from: pso)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    func test_PersistenceToDomain_givenMalformedCounterPartyType_whenMapping_thenInvalidEnumTypeMappingErrorsThrown() {
        // Setup
        let expected = MappingErrors.invalidEnumType
        
        let pso = RealmFeedItem(
            feedItemUid: UUID(),
            categoryUid: UUID(),
            amount: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            sourceAmount: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            direction: DirectionType.OUT.rawValue,
            updatedAt: date,
            transactionTime: date,
            settlementTime: date,
            retryAllocationUntilTime: date,
            source: SourceType.MASTER_CARD.rawValue,
            sourceSubType: SourceSubType.ANDROID_PAY.rawValue,
            status: StatusType.SETTLED.rawValue,
            transactingApplicationuserUid: UUID(),
            counterPartyType: -1,
            counterPartyName: "Sainsbury's Croydon",
            counterPartySubEntityUid: UUID(),
            counterPartySubEntityName: "",
            counterPartySubEntityIdentifier: "",
            counterPartySubEntitySubIdentifier: "",
            exchangeRate: 40120,
            totalFees: 40120,
            totalFeeAmount: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            reference: "Apply to Reference",
            country: CountryType.GB.rawValue,
            spendingCategory: SpendingCategoryType.OTHER.rawValue,
            userNote: "Apply to Receipts",
            hasAttachement: false,
            hasReceipt: false
        )
        
        // When, Then and Verify
        XCTAssertThrowsError(try FeedItemMapper.toDomain(from: pso)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    func test_PersistenceToDomain_givenMalformedCountryType_whenMapping_thenInvalidEnumTypeMappingErrorsThrown() {
        // Setup
        let expected = MappingErrors.invalidEnumType
        
        let pso = RealmFeedItem(
            feedItemUid: UUID(),
            categoryUid: UUID(),
            amount: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            sourceAmount: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            direction: DirectionType.OUT.rawValue,
            updatedAt: date,
            transactionTime: date,
            settlementTime: date,
            retryAllocationUntilTime: date,
            source: SourceType.MASTER_CARD.rawValue,
            sourceSubType: SourceSubType.ANDROID_PAY.rawValue,
            status: StatusType.SETTLED.rawValue,
            transactingApplicationuserUid: UUID(),
            counterPartyType: CounterPartyType.CUSTOMER.rawValue,
            counterPartyName: "Sainsbury's Croydon",
            counterPartySubEntityUid: UUID(),
            counterPartySubEntityName: "",
            counterPartySubEntityIdentifier: "",
            counterPartySubEntitySubIdentifier: "",
            exchangeRate: 40120,
            totalFees: 40120,
            totalFeeAmount: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            reference: "Apply to Reference",
            country: -1,
            spendingCategory: SpendingCategoryType.OTHER.rawValue,
            userNote: "Apply to Receipts",
            hasAttachement: false,
            hasReceipt: false
        )
        
        // When, Then and Verify
        XCTAssertThrowsError(try FeedItemMapper.toDomain(from: pso)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    func test_PersistenceToDomain_givenMalformedSpendingCategoryType_whenMapping_thenInvalidEnumTypeMappingErrorsThrown() {
        // Setup
        let expected = MappingErrors.invalidEnumType
        
        let pso = RealmFeedItem(
            feedItemUid: UUID(),
            categoryUid: UUID(),
            amount: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            sourceAmount: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            direction: DirectionType.OUT.rawValue,
            updatedAt: date,
            transactionTime: date,
            settlementTime: date,
            retryAllocationUntilTime: date,
            source: SourceType.MASTER_CARD.rawValue,
            sourceSubType: SourceSubType.ANDROID_PAY.rawValue,
            status: StatusType.SETTLED.rawValue,
            transactingApplicationuserUid: UUID(),
            counterPartyType: CounterPartyType.CUSTOMER.rawValue,
            counterPartyName: "Sainsbury's Croydon",
            counterPartySubEntityUid: UUID(),
            counterPartySubEntityName: "",
            counterPartySubEntityIdentifier: "",
            counterPartySubEntitySubIdentifier: "",
            exchangeRate: 40120,
            totalFees: 40120,
            totalFeeAmount: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            reference: "Apply to Reference",
            country: CountryType.GB.rawValue,
            spendingCategory: -1,
            userNote: "Apply to Receipts",
            hasAttachement: false,
            hasReceipt: false
        )
        
        // When, Then and Verify
        XCTAssertThrowsError(try FeedItemMapper.toDomain(from: pso)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    func test_PersistenceToDomain_givenMalformedAmount_whenMapping_thenInvalidEmbeddedObjectMappingErrorsThrown() {
        // Setup
        let expected = MappingErrors.invalidEmbeddedObject
        
        let pso = RealmFeedItem(
            feedItemUid: UUID(),
            categoryUid: UUID(),
            amount: RealmCurrencyAndAmount(
                currency: -1,
                minorUnits: 400
            ),
            sourceAmount: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            direction: DirectionType.OUT.rawValue,
            updatedAt: date,
            transactionTime: date,
            settlementTime: date,
            retryAllocationUntilTime: date,
            source: SourceType.MASTER_CARD.rawValue,
            sourceSubType: SourceSubType.ANDROID_PAY.rawValue,
            status: StatusType.SETTLED.rawValue,
            transactingApplicationuserUid: UUID(),
            counterPartyType: CounterPartyType.CUSTOMER.rawValue,
            counterPartyName: "Sainsbury's Croydon",
            counterPartySubEntityUid: UUID(),
            counterPartySubEntityName: "",
            counterPartySubEntityIdentifier: "",
            counterPartySubEntitySubIdentifier: "",
            exchangeRate: 40120,
            totalFees: 40120,
            totalFeeAmount: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            reference: "Apply to Reference",
            country: CountryType.GB.rawValue,
            spendingCategory: SpendingCategoryType.OTHER.rawValue,
            userNote: "Apply to Receipts",
            hasAttachement: false,
            hasReceipt: false
        )
        
        // When, Then and Verify
        XCTAssertThrowsError(try FeedItemMapper.toDomain(from: pso)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }

    func test_PersistenceToDomain_givenNilAmount_whenMapping_thenInvalidEmbeddedObjectMappingErrorsThrown() {
        // Setup
        let expected = MappingErrors.invalidEmbeddedObject
        
        let pso = RealmFeedItem(
            feedItemUid: UUID(),
            categoryUid: UUID(),
            amount: nil,
            sourceAmount: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            direction: DirectionType.OUT.rawValue,
            updatedAt: date,
            transactionTime: date,
            settlementTime: date,
            retryAllocationUntilTime: date,
            source: SourceType.MASTER_CARD.rawValue,
            sourceSubType: SourceSubType.ANDROID_PAY.rawValue,
            status: StatusType.SETTLED.rawValue,
            transactingApplicationuserUid: UUID(),
            counterPartyType: CounterPartyType.CUSTOMER.rawValue,
            counterPartyName: "Sainsbury's Croydon",
            counterPartySubEntityUid: UUID(),
            counterPartySubEntityName: "",
            counterPartySubEntityIdentifier: "",
            counterPartySubEntitySubIdentifier: "",
            exchangeRate: 40120,
            totalFees: 40120,
            totalFeeAmount: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            reference: "Apply to Reference",
            country: CountryType.GB.rawValue,
            spendingCategory: SpendingCategoryType.OTHER.rawValue,
            userNote: "Apply to Receipts",
            hasAttachement: false,
            hasReceipt: false
        )
        
        // When, Then and Verify
        XCTAssertThrowsError(try FeedItemMapper.toDomain(from: pso)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    
    func test_PersistenceToDomain_givenMalformedSourceAmount_whenMapping_thenInvalidEmbeddedObjectMappingErrorsThrown() {
        // Setup
        let expected = MappingErrors.invalidEmbeddedObject
        
        let pso = RealmFeedItem(
            feedItemUid: UUID(),
            categoryUid: UUID(),
            amount: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            sourceAmount: RealmCurrencyAndAmount(
                currency: -1,
                minorUnits: 400
            ),
            direction: DirectionType.OUT.rawValue,
            updatedAt: date,
            transactionTime: date,
            settlementTime: date,
            retryAllocationUntilTime: date,
            source: SourceType.MASTER_CARD.rawValue,
            sourceSubType: SourceSubType.ANDROID_PAY.rawValue,
            status: StatusType.SETTLED.rawValue,
            transactingApplicationuserUid: UUID(),
            counterPartyType: CounterPartyType.CUSTOMER.rawValue,
            counterPartyName: "Sainsbury's Croydon",
            counterPartySubEntityUid: UUID(),
            counterPartySubEntityName: "",
            counterPartySubEntityIdentifier: "",
            counterPartySubEntitySubIdentifier: "",
            exchangeRate: 40120,
            totalFees: 40120,
            totalFeeAmount: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            reference: "Apply to Reference",
            country: CountryType.GB.rawValue,
            spendingCategory: SpendingCategoryType.OTHER.rawValue,
            userNote: "Apply to Receipts",
            hasAttachement: false,
            hasReceipt: false
        )
        
        // When, Then and Verify
        XCTAssertThrowsError(try FeedItemMapper.toDomain(from: pso)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    func test_PersistenceToDomain_givenMalformedTotalFeeAmount_whenMapping_thenInvalidEmbeddedObjectMappingErrorsThrown() {
        // Setup
        let expected = MappingErrors.invalidEmbeddedObject
        
        let pso = RealmFeedItem(
            feedItemUid: UUID(),
            categoryUid: UUID(),
            amount: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            sourceAmount: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            direction: DirectionType.OUT.rawValue,
            updatedAt: date,
            transactionTime: date,
            settlementTime: date,
            retryAllocationUntilTime: date,
            source: SourceType.MASTER_CARD.rawValue,
            sourceSubType: SourceSubType.ANDROID_PAY.rawValue,
            status: StatusType.SETTLED.rawValue,
            transactingApplicationuserUid: UUID(),
            counterPartyType: CounterPartyType.CUSTOMER.rawValue,
            counterPartyName: "Sainsbury's Croydon",
            counterPartySubEntityUid: UUID(),
            counterPartySubEntityName: "",
            counterPartySubEntityIdentifier: "",
            counterPartySubEntitySubIdentifier: "",
            exchangeRate: 40120,
            totalFees: 40120,
            totalFeeAmount: RealmCurrencyAndAmount(
                currency: -1,
                minorUnits: 400
            ),
            reference: "Apply to Reference",
            country: CountryType.GB.rawValue,
            spendingCategory: SpendingCategoryType.OTHER.rawValue,
            userNote: "Apply to Receipts",
            hasAttachement: false,
            hasReceipt: false
        )
        
        // When, Then and Verify
        XCTAssertThrowsError(try FeedItemMapper.toDomain(from: pso)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    func test_PersistenceToDomain_givenNilTotalFeeAmount_whenMapping_thenExpectedDOmainObjectReturned() {
        // Setup
        let expected = FeedItem(
            feedItemUid: UUID(),
            categoryUid: UUID(),
            amount: CurrencyAndAmount(
                currency: CurrencyType.GBP,
                minorUnits: 400
            ),
            sourceAmount: CurrencyAndAmount(
                currency: CurrencyType.GBP,
                minorUnits: 400
            ),
            direction: DirectionType.OUT,
            updatedAt: date,
            transactionTime: date,
            settlementTime: date,
            retryAllocationUntilTime: date,
            source: SourceType.MASTER_CARD,
            sourceSubType: SourceSubType.CONTACTLESS,
            status: StatusType.SETTLED,
            transactingApplicationUserUid: UUID(),
            counterPartyType: CounterPartyType.CUSTOMER,
            counterPartyName: "Sainsbury's Croydon",
            counterPartySubEntityUid: UUID(),
            counterPartySubEntityName: "",
            counterPartySubEntityIdentifier: "",
            counterPartySubEntitySubIdentifier: "",
            exchangeRate: 41000,
            totalFees: 41000,
            totalFeeAmount: nil,
            reference: "",
            country: CountryType.GB,
            spendingCategory: SpendingCategoryType.OTHER,
            userNote: "Add to receipts",
            roundUp: AssociatedFeedRoundUp(
                goalCategoryUid: UUID(),
                amount: CurrencyAndAmount(
                    currency: CurrencyType.GBP,
                    minorUnits: 400
                )
            ),
            hasAttachment: false,
            hasReceipt: false,
            batchPaymentDetails: nil
        )
        
        let pso = RealmFeedItem(
            feedItemUid: expected.feedItemUid,
            categoryUid: expected.categoryUid,
            amount: RealmCurrencyAndAmount(
                currency: expected.amount.currency.rawValue,
                minorUnits: expected.amount.minorUnits
            ),
            sourceAmount: RealmCurrencyAndAmount(
                currency: expected.sourceAmount.currency.rawValue,
                minorUnits: expected.sourceAmount.minorUnits
            ),
            direction: expected.direction.rawValue,
            updatedAt: expected.updatedAt,
            transactionTime: expected.transactionTime,
            settlementTime: expected.settlementTime,
            retryAllocationUntilTime: expected.retryAllocationUntilTime,
            source: expected.source.rawValue,
            sourceSubType: expected.sourceSubType.rawValue,
            status: expected.status.rawValue,
            transactingApplicationuserUid: expected.transactingApplicationUserUid,
            counterPartyType: expected.counterPartyType.rawValue,
            counterPartyName: expected.counterPartyName,
            counterPartySubEntityUid: expected.counterPartySubEntityUid,
            counterPartySubEntityName: expected.counterPartySubEntityName,
            counterPartySubEntityIdentifier: expected.counterPartySubEntityIdentifier,
            counterPartySubEntitySubIdentifier: expected.counterPartySubEntitySubIdentifier,
            exchangeRate: expected.exchangeRate,
            totalFees: expected.totalFees,
            totalFeeAmount: nil,
            reference: expected.reference,
            country: expected.country.rawValue,
            spendingCategory: expected.spendingCategory.rawValue,
            userNote: expected.userNote,
            hasAttachement: expected.hasAttachment,
            hasReceipt: expected.hasReceipt
        )
        
        // When
        let actual = try? FeedItemMapper.toDomain(from: pso)
        
        // When and Then
        XCTAssertEqual(actual?.feedItemUid, expected.feedItemUid)
        XCTAssertEqual(actual?.categoryUid, expected.categoryUid)
        XCTAssertEqual(actual?.amount.currency, expected.amount.currency)
        XCTAssertEqual(actual?.amount.minorUnits, expected.amount.minorUnits)
        XCTAssertEqual(actual?.sourceAmount.currency, expected.sourceAmount.currency)
        XCTAssertEqual(actual?.sourceAmount.minorUnits, expected.sourceAmount.minorUnits)
        XCTAssertEqual(actual?.direction, expected.direction)
        XCTAssertEqual(actual?.updatedAt, expected.updatedAt)
        XCTAssertEqual(actual?.transactionTime, expected.transactionTime)
        XCTAssertEqual(actual?.settlementTime, expected.settlementTime)
        XCTAssertEqual(actual?.retryAllocationUntilTime, expected.retryAllocationUntilTime)
        XCTAssertEqual(actual?.source, expected.source)
        XCTAssertEqual(actual?.sourceSubType, expected.sourceSubType)
        XCTAssertEqual(actual?.status, expected.status)
        XCTAssertEqual(actual?.transactingApplicationUserUid, expected.transactingApplicationUserUid)
        XCTAssertEqual(actual?.counterPartyType, expected.counterPartyType)
        XCTAssertEqual(actual?.counterPartyName, expected.counterPartyName)
        XCTAssertEqual(actual?.counterPartySubEntityUid, expected.counterPartySubEntityUid)
        XCTAssertEqual(actual?.counterPartySubEntityName, expected.counterPartySubEntityName)
        XCTAssertEqual(actual?.counterPartySubEntityIdentifier, expected.counterPartySubEntityIdentifier)
        XCTAssertEqual(actual?.counterPartySubEntitySubIdentifier, expected.counterPartySubEntitySubIdentifier)
        XCTAssertEqual(actual?.exchangeRate, expected.exchangeRate)
        XCTAssertEqual(actual?.totalFees, expected.totalFees)
        XCTAssertEqual(actual?.totalFeeAmount?.currency, expected.totalFeeAmount?.currency)
        XCTAssertEqual(actual?.totalFeeAmount?.minorUnits, expected.totalFeeAmount?.minorUnits)
        XCTAssertEqual(actual?.reference, expected.reference)
        XCTAssertEqual(actual?.hasAttachment, expected.hasAttachment)
        XCTAssertEqual(actual?.hasReceipt, expected.hasReceipt)
        XCTAssertEqual(actual?.batchPaymentDetails, expected.batchPaymentDetails)
    }
    
    func test_PersistenceToDomain_givenMalformedRoundUp_whenMapping_thenInvalidEmbeddedObjectMappingErrorsThrown() {
        // Setup
        let expected = MappingErrors.invalidEmbeddedObject
        
        let pso = RealmFeedItem(
            feedItemUid: UUID(),
            categoryUid: UUID(),
            amount: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            sourceAmount: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            direction: DirectionType.OUT.rawValue,
            updatedAt: date,
            transactionTime: date,
            settlementTime: date,
            retryAllocationUntilTime: date,
            source: SourceType.MASTER_CARD.rawValue,
            sourceSubType: SourceSubType.ANDROID_PAY.rawValue,
            status: StatusType.SETTLED.rawValue,
            transactingApplicationuserUid: UUID(),
            counterPartyType: CounterPartyType.CUSTOMER.rawValue,
            counterPartyName: "Sainsbury's Croydon",
            counterPartySubEntityUid: UUID(),
            counterPartySubEntityName: "",
            counterPartySubEntityIdentifier: "",
            counterPartySubEntitySubIdentifier: "",
            exchangeRate: 40120,
            totalFees: 40120,
            totalFeeAmount: RealmCurrencyAndAmount(
                currency: CurrencyType.GBP.rawValue,
                minorUnits: 400
            ),
            reference: "Apply to Reference",
            country: CountryType.GB.rawValue,
            spendingCategory: SpendingCategoryType.OTHER.rawValue,
            userNote: "Apply to Receipts",
            roundUp: RealmAssociatedFeedRoundUp(
                goalCategoryUid: UUID(),
                amount: RealmCurrencyAndAmount(
                    currency: -1, // CurrencyType.GBP.rawValue,
                    minorUnits: 400
                )
            ),
            hasAttachement: false,
            hasReceipt: false
        )
        
        // When, Then and Verify
        XCTAssertThrowsError(try FeedItemMapper.toDomain(from: pso)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
        // TODO: Given nil roundUp, when Mapping, then Expected Domain Object Returned
    func test_PersistenceToDomain_givenNilRoundUp_whenMapping_thenExpectedDOmainObjectReturned() {
        // Setup
        let expected = FeedItem(
            feedItemUid: UUID(),
            categoryUid: UUID(),
            amount: CurrencyAndAmount(
                currency: CurrencyType.GBP,
                minorUnits: 400
            ),
            sourceAmount: CurrencyAndAmount(
                currency: CurrencyType.GBP,
                minorUnits: 400
            ),
            direction: DirectionType.OUT,
            updatedAt: date,
            transactionTime: date,
            settlementTime: date,
            retryAllocationUntilTime: date,
            source: SourceType.MASTER_CARD,
            sourceSubType: SourceSubType.CONTACTLESS,
            status: StatusType.SETTLED,
            transactingApplicationUserUid: UUID(),
            counterPartyType: CounterPartyType.CUSTOMER,
            counterPartyName: "Sainsbury's Croydon",
            counterPartySubEntityUid: UUID(),
            counterPartySubEntityName: "",
            counterPartySubEntityIdentifier: "",
            counterPartySubEntitySubIdentifier: "",
            exchangeRate: 41000,
            totalFees: 41000,
            totalFeeAmount: CurrencyAndAmount(
                currency: CurrencyType.GBP,
                minorUnits: 400
            ),
            reference: "",
            country: CountryType.GB,
            spendingCategory: SpendingCategoryType.OTHER,
            userNote: "Add to receipts",
            roundUp: nil,
            hasAttachment: false,
            hasReceipt: false,
            batchPaymentDetails: nil
        )
        
        let pso = RealmFeedItem(
            feedItemUid: expected.feedItemUid,
            categoryUid: expected.categoryUid,
            amount: RealmCurrencyAndAmount(
                currency: expected.amount.currency.rawValue,
                minorUnits: expected.amount.minorUnits
            ),
            sourceAmount: RealmCurrencyAndAmount(
                currency: expected.sourceAmount.currency.rawValue,
                minorUnits: expected.sourceAmount.minorUnits
            ),
            direction: expected.direction.rawValue,
            updatedAt: expected.updatedAt,
            transactionTime: expected.transactionTime,
            settlementTime: expected.settlementTime,
            retryAllocationUntilTime: expected.retryAllocationUntilTime,
            source: expected.source.rawValue,
            sourceSubType: expected.sourceSubType.rawValue,
            status: expected.status.rawValue,
            transactingApplicationuserUid: expected.transactingApplicationUserUid,
            counterPartyType: expected.counterPartyType.rawValue,
            counterPartyName: expected.counterPartyName,
            counterPartySubEntityUid: expected.counterPartySubEntityUid,
            counterPartySubEntityName: expected.counterPartySubEntityName,
            counterPartySubEntityIdentifier: expected.counterPartySubEntityIdentifier,
            counterPartySubEntitySubIdentifier: expected.counterPartySubEntitySubIdentifier,
            exchangeRate: expected.exchangeRate,
            totalFees: expected.totalFees,
            totalFeeAmount: RealmCurrencyAndAmount(
                currency: expected.totalFeeAmount!.currency.rawValue,
                minorUnits: expected.totalFeeAmount!.minorUnits
            ),
            reference: expected.reference,
            country: expected.country.rawValue,
            spendingCategory: expected.spendingCategory.rawValue,
            userNote: expected.userNote,
            hasAttachement: expected.hasAttachment,
            hasReceipt: expected.hasReceipt
        )
        
        // When
        let actual = try? FeedItemMapper.toDomain(from: pso)
        
        // When and Then
        XCTAssertEqual(actual?.feedItemUid, expected.feedItemUid)
        XCTAssertEqual(actual?.categoryUid, expected.categoryUid)
        XCTAssertEqual(actual?.amount.currency, expected.amount.currency)
        XCTAssertEqual(actual?.amount.minorUnits, expected.amount.minorUnits)
        XCTAssertEqual(actual?.sourceAmount.currency, expected.sourceAmount.currency)
        XCTAssertEqual(actual?.sourceAmount.minorUnits, expected.sourceAmount.minorUnits)
        XCTAssertEqual(actual?.direction, expected.direction)
        XCTAssertEqual(actual?.updatedAt, expected.updatedAt)
        XCTAssertEqual(actual?.transactionTime, expected.transactionTime)
        XCTAssertEqual(actual?.settlementTime, expected.settlementTime)
        XCTAssertEqual(actual?.retryAllocationUntilTime, expected.retryAllocationUntilTime)
        XCTAssertEqual(actual?.source, expected.source)
        XCTAssertEqual(actual?.sourceSubType, expected.sourceSubType)
        XCTAssertEqual(actual?.status, expected.status)
        XCTAssertEqual(actual?.transactingApplicationUserUid, expected.transactingApplicationUserUid)
        XCTAssertEqual(actual?.counterPartyType, expected.counterPartyType)
        XCTAssertEqual(actual?.counterPartyName, expected.counterPartyName)
        XCTAssertEqual(actual?.counterPartySubEntityUid, expected.counterPartySubEntityUid)
        XCTAssertEqual(actual?.counterPartySubEntityName, expected.counterPartySubEntityName)
        XCTAssertEqual(actual?.counterPartySubEntityIdentifier, expected.counterPartySubEntityIdentifier)
        XCTAssertEqual(actual?.counterPartySubEntitySubIdentifier, expected.counterPartySubEntitySubIdentifier)
        XCTAssertEqual(actual?.exchangeRate, expected.exchangeRate)
        XCTAssertEqual(actual?.totalFees, expected.totalFees)
        XCTAssertEqual(actual?.totalFeeAmount?.currency, expected.totalFeeAmount?.currency)
        XCTAssertEqual(actual?.totalFeeAmount?.minorUnits, expected.totalFeeAmount?.minorUnits)
        XCTAssertEqual(actual?.reference, expected.reference)
        XCTAssertEqual(actual?.roundUp, expected.roundUp)
        XCTAssertEqual(actual?.hasAttachment, expected.hasAttachment)
        XCTAssertEqual(actual?.hasReceipt, expected.hasReceipt)
        XCTAssertEqual(actual?.batchPaymentDetails, expected.batchPaymentDetails)
    }
    
    // Batch Persistence Store to Domain
    
    func test_BatchPersistenceStoretoDomain_withValidParams_whenMapping_thenReturnsExpectedDomainObjectArray() {
        let psos = [
            RealmFeedItem(
                feedItemUid: UUID(),
                categoryUid: UUID(),
                amount: RealmCurrencyAndAmount(
                    currency: CurrencyType.GBP.rawValue,
                    minorUnits: 400,
                ),
                sourceAmount: RealmCurrencyAndAmount(
                    currency: CurrencyType.GBP.rawValue,
                    minorUnits: 400,
                ),
                direction: DirectionType.OUT.rawValue,
                updatedAt: date,
                transactionTime: date,
                settlementTime: date,
                retryAllocationUntilTime: date,
                source: SourceType.MASTER_CARD.rawValue,
                sourceSubType: SourceSubType.CHIP_AND_PIN.rawValue,
                status: StatusType.SETTLED.rawValue,
                transactingApplicationuserUid: UUID(),
                counterPartyType: CounterPartyType.CUSTOMER.rawValue,
                counterPartyName: "Sainsbury's Croydon",
                counterPartySubEntityUid: UUID(),
                counterPartySubEntityName: "Not provided",
                counterPartySubEntityIdentifier: "identifier",
                counterPartySubEntitySubIdentifier: "sub_identifier",
                exchangeRate: 234123,
                totalFees: 223141,
                totalFeeAmount: RealmCurrencyAndAmount(
                    currency: CurrencyType.GBP.rawValue,
                    minorUnits: 400
                ),
                reference: "some-reference",
                country: CountryType.GB.rawValue,
                spendingCategory: SpendingCategoryType.SHOPPING.rawValue,
                userNote: "submit receipt",
                roundUp: RealmAssociatedFeedRoundUp(
                    goalCategoryUid: UUID(),
                    amount: RealmCurrencyAndAmount(
                        currency: CurrencyType.GBP.rawValue,
                        minorUnits: 400,
                    )
                ),
                hasAttachement: false,
                hasReceipt: false,
            ),
            RealmFeedItem(
                feedItemUid: UUID(),
                categoryUid: UUID(),
                amount: RealmCurrencyAndAmount(
                    currency: CurrencyType.GBP.rawValue,
                    minorUnits: 400,
                ),
                sourceAmount: RealmCurrencyAndAmount(
                    currency: CurrencyType.GBP.rawValue,
                    minorUnits: 400,
                ),
                direction: DirectionType.OUT.rawValue,
                updatedAt: date,
                transactionTime: date,
                settlementTime: date,
                retryAllocationUntilTime: date,
                source: SourceType.MASTER_CARD.rawValue,
                sourceSubType: SourceSubType.CHIP_AND_PIN.rawValue,
                status: StatusType.SETTLED.rawValue,
                transactingApplicationuserUid: UUID(),
                counterPartyType: CounterPartyType.CUSTOMER.rawValue,
                counterPartyName: "Sainsbury's Newport",
                counterPartySubEntityUid: UUID(),
                counterPartySubEntityName: "Not provided",
                counterPartySubEntityIdentifier: "identifier",
                counterPartySubEntitySubIdentifier: "sub_identifier",
                exchangeRate: 234123,
                totalFees: 223141,
                totalFeeAmount: RealmCurrencyAndAmount(
                    currency: CurrencyType.GBP.rawValue,
                    minorUnits: 400
                ),
                reference: "some-reference",
                country: CountryType.GB.rawValue,
                spendingCategory: SpendingCategoryType.SHOPPING.rawValue,
                userNote: "submit receipt",
                roundUp: RealmAssociatedFeedRoundUp(
                    goalCategoryUid: UUID(),
                    amount: RealmCurrencyAndAmount(
                        currency: CurrencyType.GBP.rawValue,
                        minorUnits: 400,
                    )
                ),
                hasAttachement: false,
                hasReceipt: false,
            ),
       ]
        
        var expectedList: [FeedItem] = []
        
        for pso in psos {
            expectedList.append(FeedItem(
                feedItemUid: pso.feedItemUid,
                categoryUid: pso.categoryUid,
                amount: CurrencyAndAmount(
                    currency: CurrencyType(rawValue: pso.amount!.currency)!,
                    minorUnits: pso.amount!.minorUnits
                ),
                sourceAmount: CurrencyAndAmount(
                    currency: CurrencyType(rawValue: pso.sourceAmount!.currency)!,
                    minorUnits: pso.amount!.minorUnits
                ),
                direction: DirectionType(rawValue: pso.direction)!,
                updatedAt: pso.updatedAt,
                transactionTime: pso.transactionTime,
                settlementTime: pso.settlementTime,
                retryAllocationUntilTime: pso.retryAllocationUntilTime,
                source: SourceType(rawValue: pso.source)!,
                sourceSubType: SourceSubType(rawValue: pso.sourceSubType)!,
                status: StatusType(rawValue: pso.status)!,
                transactingApplicationUserUid: pso.transactingApplicationuserUid,
                counterPartyType: CounterPartyType(rawValue: pso.counterPartyType)!,
                counterPartyName: pso.counterPartyName,
                counterPartySubEntityUid: pso.counterPartySubEntityUid,
                counterPartySubEntityName: pso.counterPartySubEntityName,
                counterPartySubEntityIdentifier: pso.counterPartySubEntityIdentifier,
                counterPartySubEntitySubIdentifier: pso.counterPartySubEntitySubIdentifier,
                exchangeRate: pso.exchangeRate,
                totalFees: pso.totalFees,
                totalFeeAmount: CurrencyAndAmount(
                    currency: CurrencyType(rawValue: pso.totalFeeAmount!.currency)!,
                    minorUnits: pso.totalFeeAmount!.minorUnits
                ),
                reference: pso.reference,
                country: CountryType(rawValue: pso.country)!,
                spendingCategory: SpendingCategoryType(rawValue: pso.spendingCategory)!,
                userNote: pso.userNote,
                roundUp: AssociatedFeedRoundUp(
                    goalCategoryUid: pso.roundUp!.goalCategoryUid,
                    amount: CurrencyAndAmount(
                        currency: CurrencyType(rawValue: pso.roundUp!.amount!.currency)!,
                        minorUnits: pso.roundUp!.amount!.minorUnits,
                    )
                ),
                hasAttachment: pso.hasAttachement,
                hasReceipt: pso.hasReceipt,
                batchPaymentDetails: nil
            ))
        }
        
        // When
        let actual = try? FeedItemMapper.toDomain(from: psos)
        
        // Then and Verify
        XCTAssertEqual(actual?.count, expectedList.count)
        
        for i in 0..<expectedList.count {
            XCTAssertEqual(actual?[i].feedItemUid, expectedList[i].feedItemUid)
            XCTAssertEqual(actual?[i].categoryUid, expectedList[i].categoryUid)
            XCTAssertEqual(actual?[i].amount.currency, expectedList[i].amount.currency)
            XCTAssertEqual(actual?[i].amount.minorUnits, expectedList[i].amount.minorUnits)
            XCTAssertEqual(actual?[i].sourceAmount.currency, expectedList[i].sourceAmount.currency)
            XCTAssertEqual(actual?[i].sourceAmount.minorUnits, expectedList[i].sourceAmount.minorUnits)
            XCTAssertEqual(actual?[i].direction, expectedList[i].direction)
            XCTAssertEqual(actual?[i].updatedAt, expectedList[i].updatedAt)
            XCTAssertEqual(actual?[i].transactionTime, expectedList[i].transactionTime)
            XCTAssertEqual(actual?[i].settlementTime, expectedList[i].settlementTime)
            XCTAssertEqual(actual?[i].retryAllocationUntilTime, expectedList[i].retryAllocationUntilTime)
            XCTAssertEqual(actual?[i].source, expectedList[i].source)
            XCTAssertEqual(actual?[i].sourceSubType, expectedList[i].sourceSubType)
            XCTAssertEqual(actual?[i].status, expectedList[i].status)
            XCTAssertEqual(actual?[i].transactingApplicationUserUid, expectedList[i].transactingApplicationUserUid)
            XCTAssertEqual(actual?[i].counterPartyType, expectedList[i].counterPartyType)
            XCTAssertEqual(actual?[i].counterPartyName, expectedList[i].counterPartyName)
            XCTAssertEqual(actual?[i].counterPartySubEntityUid, expectedList[i].counterPartySubEntityUid)
            XCTAssertEqual(actual?[i].counterPartySubEntityName, expectedList[i].counterPartySubEntityName)
            XCTAssertEqual(actual?[i].counterPartySubEntityIdentifier, expectedList[i].counterPartySubEntityIdentifier)
            XCTAssertEqual(actual?[i].counterPartySubEntitySubIdentifier, expectedList[i].counterPartySubEntitySubIdentifier)
            XCTAssertEqual(actual?[i].exchangeRate, expectedList[i].exchangeRate)
            XCTAssertEqual(actual?[i].totalFees, expectedList[i].totalFees)
            XCTAssertEqual(actual?[i].totalFeeAmount?.currency, expectedList[i].totalFeeAmount?.currency)
            XCTAssertEqual(actual?[i].totalFeeAmount?.minorUnits, expectedList[i].totalFeeAmount?.minorUnits)
            XCTAssertEqual(actual?[i].reference, expectedList[i].reference)
            XCTAssertEqual(actual?[i].hasAttachment, expectedList[i].hasAttachment)
            XCTAssertEqual(actual?[i].hasReceipt, expectedList[i].hasReceipt)
            XCTAssertEqual(actual?[i].batchPaymentDetails, expectedList[i].batchPaymentDetails)
        }
    }
    
    // Domain to Persistence Store
    
    // TODO: Given valid params, when Mapping, then Expected PersistenceStore object returned
    func test_DomainToPersistenceStore_givenValidParams_whenMapping_thenExpectedObjectReturned() {
        // Setup
        let object = FeedItem(
            feedItemUid: UUID(),
            categoryUid: UUID(),
            amount: CurrencyAndAmount(
                currency: CurrencyType.GBP,
                minorUnits: 400
            ),
            sourceAmount: CurrencyAndAmount(
                currency: CurrencyType.GBP,
                minorUnits: 400
            ),
            direction: DirectionType.OUT,
            updatedAt: date,
            transactionTime: date,
            settlementTime: date,
            retryAllocationUntilTime: date,
            source: SourceType.MASTER_CARD,
            sourceSubType: SourceSubType.ANDROID_PAY,
            status: StatusType.PENDING,
            transactingApplicationUserUid: UUID(),
            counterPartyType: CounterPartyType.CUSTOMER,
            counterPartyName: "Sainsbury's Croydon",
            counterPartySubEntityUid: UUID(),
            counterPartySubEntityName: "",
            counterPartySubEntityIdentifier: "",
            counterPartySubEntitySubIdentifier: "",
            exchangeRate: 4014,
            totalFees: 4014,
            totalFeeAmount: CurrencyAndAmount(
                currency: CurrencyType.GBP,
                minorUnits: 400
            ),
            reference: "Food money",
            country: CountryType.GB,
            spendingCategory: SpendingCategoryType.OTHER,
            userNote: "Append to receipts",
            roundUp: AssociatedFeedRoundUp(
                goalCategoryUid: UUID(),
                amount: CurrencyAndAmount(
                    currency: CurrencyType.GBP,
                    minorUnits: 400
                )
            ),
            hasAttachment: false,
            hasReceipt: false,
            batchPaymentDetails: nil
        )
        
        let expected = RealmFeedItem(
            feedItemUid: object.feedItemUid,
            categoryUid: object.categoryUid,
            amount: RealmCurrencyAndAmount(
                currency: object.amount.currency.rawValue,
                minorUnits: object.amount.minorUnits,
            ),
            sourceAmount: RealmCurrencyAndAmount(
                currency: object.sourceAmount.currency.rawValue,
                minorUnits: object.sourceAmount.minorUnits
            ),
            direction: object.direction.rawValue,
            updatedAt: object.updatedAt,
            transactionTime: object.transactionTime,
            settlementTime: object.settlementTime,
            retryAllocationUntilTime: object.retryAllocationUntilTime,
            source: object.source.rawValue,
            sourceSubType: object.sourceSubType.rawValue,
            status: object.status.rawValue,
            transactingApplicationuserUid: object.transactingApplicationUserUid,
            counterPartyType: object.counterPartyType.rawValue,
            counterPartyName: object.counterPartyName,
            counterPartySubEntityUid: object.counterPartySubEntityUid,
            counterPartySubEntityName: object.counterPartySubEntityName,
            counterPartySubEntityIdentifier: object.counterPartySubEntityIdentifier,
            counterPartySubEntitySubIdentifier: object.counterPartySubEntitySubIdentifier,
            exchangeRate: object.exchangeRate,
            totalFees: object.totalFees,
            totalFeeAmount: RealmCurrencyAndAmount(
                currency: object.totalFeeAmount!.currency.rawValue,
                minorUnits: object.totalFeeAmount!.minorUnits
            ),
            reference: object.reference,
            country: object.country.rawValue,
            spendingCategory: object.spendingCategory.rawValue,
            userNote: object.userNote,
            roundUp: RealmAssociatedFeedRoundUp(
                goalCategoryUid: object.roundUp!.goalCategoryUid,
                amount: RealmCurrencyAndAmount(
                    currency: object.roundUp!.amount.currency.rawValue,
                    minorUnits: 400
                )
            ),
            hasAttachement: object.hasAttachment,
            hasReceipt: object.hasReceipt
        )
        
        // When
        let actual = try? FeedItemMapper.toPersistenceStore(from: object)
        
        // Then and Verify
        XCTAssertEqual(actual?.feedItemUid, expected.feedItemUid)
        XCTAssertEqual(actual?.categoryUid, expected.categoryUid)
        XCTAssertEqual(actual?.amount!.currency, expected.amount!.currency)
        XCTAssertEqual(actual?.amount!.minorUnits, expected.amount!.minorUnits)
        XCTAssertEqual(actual?.sourceAmount!.currency, expected.sourceAmount!.currency)
        XCTAssertEqual(actual?.sourceAmount!.minorUnits, expected.sourceAmount!.minorUnits)
        XCTAssertEqual(actual?.direction, expected.direction)
        XCTAssertEqual(actual?.updatedAt, expected.updatedAt)
        XCTAssertEqual(actual?.transactionTime, expected.transactionTime)
        XCTAssertEqual(actual?.settlementTime, expected.settlementTime)
        XCTAssertEqual(actual?.retryAllocationUntilTime, expected.retryAllocationUntilTime)
        XCTAssertEqual(actual?.source, expected.source)
        XCTAssertEqual(actual?.sourceSubType, expected.sourceSubType)
        XCTAssertEqual(actual?.status, expected.status)
        XCTAssertEqual(actual?.transactingApplicationuserUid, expected.transactingApplicationuserUid)
        XCTAssertEqual(actual?.counterPartyType, expected.counterPartyType)
        XCTAssertEqual(actual?.counterPartyName, expected.counterPartyName)
        XCTAssertEqual(actual?.counterPartySubEntityUid, expected.counterPartySubEntityUid)
        XCTAssertEqual(actual?.counterPartySubEntityName, expected.counterPartySubEntityName)
        XCTAssertEqual(actual?.counterPartySubEntityIdentifier, expected.counterPartySubEntityIdentifier)
        XCTAssertEqual(actual?.counterPartySubEntitySubIdentifier, expected.counterPartySubEntitySubIdentifier)
        XCTAssertEqual(actual?.exchangeRate, expected.exchangeRate)
        XCTAssertEqual(actual?.totalFees, expected.totalFees)
        XCTAssertEqual(actual?.totalFeeAmount!.currency, expected.totalFeeAmount!.currency)
        XCTAssertEqual(actual?.totalFeeAmount!.minorUnits, expected.totalFeeAmount!.minorUnits)
        XCTAssertEqual(actual?.reference, expected.reference)
        XCTAssertEqual(actual?.country, expected.country)
        XCTAssertEqual(actual?.spendingCategory, expected.spendingCategory)
        XCTAssertEqual(actual?.userNote, expected.userNote)
        XCTAssertEqual(actual?.roundUp!.goalCategoryUid, expected.roundUp!.goalCategoryUid)
        XCTAssertEqual(actual?.roundUp!.amount!.currency, expected.roundUp!.amount!.currency)
        XCTAssertEqual(actual?.roundUp!.amount!.minorUnits, expected.roundUp!.amount!.minorUnits)
        XCTAssertEqual(actual?.hasAttachement, expected.hasAttachement)
        XCTAssertEqual(actual?.hasReceipt, expected.hasReceipt)
    }
}
