//
//  CurrencyAndAmount+ExtensionsTests.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 13/01/2026.
//

import XCTest
@testable import Core

final class CurrencyAndAmount_ExtensionTests: XCTestCase {
// MARK: - Setup and Teardown
    
    
    
// MARK: - Formatted Balance Tests
    
    func test_givenGBPCurrency_whenFormattingBalance_thenCorrectStringFormatReturned() {
        // Setup
        let expected = "£1,533.83"
        
        // Given
        let sut = CurrencyAndAmount(
            currency: CurrencyType.GBP,
            minorUnits: 153383
        )
        
        // When
        let actual = sut.formattedBalance
        
        // Then and verify
        XCTAssertEqual(actual, expected)
    }
    
    func test_givenUSDCurrency_whenFormattingBalance_thenCorrectStringFormatReturned() {
        // Setup
        let expected = "US$1,533.83"
        
        // Given
        let sut = CurrencyAndAmount(
            currency: CurrencyType.USD,
            minorUnits: 153383
        )
        
        // When
        let actual = sut.formattedBalance
        
        // Then and verify
        XCTAssertEqual(actual, expected)
    }
    
    func test_givenEURcurrency_whenFormattingBalance_thenCorrectStringFormatReturned() {
        // Setup
        let expected = "€1,533.83"
        
        // Given
        let sut = CurrencyAndAmount(
            currency: CurrencyType.EUR,
            minorUnits: 153383
        )
        
        // When
        let actual = sut.formattedBalance
        
        // Then and verify
        XCTAssertEqual(actual, expected)
    }
    
    func test_givenZeroNumber_whenFormattingBalance_thenCorrectStringFormatReturned() {
        // Setup
        let expected = "£0.00"
        
        // Given
        let sut = CurrencyAndAmount(
            currency: CurrencyType.GBP,
            minorUnits: 0
        )
        
        // When
        let actual = sut.formattedBalance
        
        // Then and verify
        XCTAssertEqual(actual, expected)
    }
    
    func test_givenWholeNumber_whenFormattingBalance_thenCorrectStringFormatReturned() {
        // Setup
        let expected = "£1,000.00"
        
        // Given
        let sut = CurrencyAndAmount(
            currency: CurrencyType.GBP,
            minorUnits: 100000
        )
        
        // When
        let actual = sut.formattedBalance
        
        // Then and verify
        XCTAssertEqual(actual, expected)
    }
    
    func test_givenAfterDecimalOnly_whenFormattingBalance_thenCorrectStringFormatReturned() {
        // Setup
        let expected = "£0.38"
        
        // Given
        let sut = CurrencyAndAmount(
            currency: CurrencyType.GBP,
            minorUnits: 38
        )
        
        // When
        let actual = sut.formattedBalance
        
        // Then and verify
        XCTAssertEqual(actual, expected)
    }
    
// MARK: - Round Up Tests
    
    func test_givenAfterDecimalOnly_whenRoundingUp_thenCorrectValueCalculatedAndReturned() {
        // Setup
        let expected = CurrencyAndAmount(
            currency: CurrencyType.GBP,
            minorUnits: 25
        )
        
        // Given
        let sut = CurrencyAndAmount(
            currency: CurrencyType.GBP,
            minorUnits: 75
        )
        
        // When
        let actual = sut.roundUpAmount()
        
        // Then and verify
        XCTAssertEqual(actual, expected)
    }
    
    func test_givenZeroNumber_whenRoundingUp_thenCorrectValueOfZeroCalculatedAndReturned() {
        // Setup
        let expected = CurrencyAndAmount(
            currency: CurrencyType.GBP,
            minorUnits: 0
        )
        
        // Given
        let sut = CurrencyAndAmount(
            currency: CurrencyType.GBP,
            minorUnits: 0
        )
        
        // When
        let actual = sut.roundUpAmount()
        
        // Then and verify
        XCTAssertEqual(actual, expected)
    }
    
    func test_givenWholeNumber_whenRoundingUp_thenCorrectValueOfZeroCalculatedAndReturned() {
        // Setup
        let expected = CurrencyAndAmount(
            currency: CurrencyType.GBP,
            minorUnits: 0
        )
        
        // Given
        let sut = CurrencyAndAmount(
            currency: CurrencyType.GBP,
            minorUnits: 50000
        )
        
        // When
        let actual = sut.roundUpAmount()
        
        // Then and verify
        XCTAssertEqual(actual, expected)
    }
    
// MARK: - Round Up Amount Tests (array)
    
    func test_givenSingleFeedItemsEntry_whenRoundingUpArray_thenCorrectValueReturned() {
        // Setup
        let expected = CurrencyAndAmount(
            currency: CurrencyType.GBP,
            minorUnits: 65
        )
        
        // Given
        let feedItem = FeedItem(
            feedItemUid: UUID(),
            categoryUid: UUID(),
            amount: CurrencyAndAmount(
                currency: .GBP,
                minorUnits: 435
            ),
            sourceAmount: CurrencyAndAmount(
                currency: .GBP,
                minorUnits: 435
            ),
            direction: .OUT,
            updatedAt: Date(),
            transactionTime: Date(),
            settlementTime: nil,
            retryAllocationUntilTime: Date(),
            source: .MASTER_CARD,
            sourceSubType: nil,
            status: .SETTLED,
            transactingApplicationUserUid: UUID(),
            counterPartyType: .CUSTOMER,
            counterPartyName: "Sainsbury's Croydon",
            counterPartySubEntityUid: nil,
            counterPartySubEntityName: nil,
            counterPartySubEntityIdentifier: nil,
            counterPartySubEntitySubIdentifier: nil,
            exchangeRate: nil,
            totalFees: nil,
            totalFeeAmount: nil,
            reference: "Test",
            country: .GB,
            spendingCategory: .OTHER,
            userNote: nil,
            roundUp: nil,
            hasAttachment: false,
            hasReceipt: false,
            batchPaymentDetails: nil
        )
            
        // When
        let actual = CurrencyAndAmount.roundUpAmount(feedItems: [feedItem])
        
        // Then
        XCTAssertEqual(actual, expected)
    }
    
    func test_givenMultipleFeedItemsEntry_whenRoundingUpArray_thenCorrectValueReturned() {
        // Setup
        let expected = CurrencyAndAmount(
            currency: CurrencyType.GBP,
            minorUnits: 65
        )
        
        // Given
        let feedItems = [
            FeedItem(
                feedItemUid: UUID(),
                categoryUid: UUID(),
                amount: CurrencyAndAmount(
                    currency: .GBP,
                    minorUnits: 435
                ),
                sourceAmount: CurrencyAndAmount(
                    currency: .GBP,
                    minorUnits: 435
                ),
                direction: .OUT,
                updatedAt: Date(),
                transactionTime: Date(),
                settlementTime: nil,
                retryAllocationUntilTime: Date(),
                source: .MASTER_CARD,
                sourceSubType: nil,
                status: .SETTLED,
                transactingApplicationUserUid: UUID(),
                counterPartyType: .CUSTOMER,
                counterPartyName: "Sainsbury's Croydon",
                counterPartySubEntityUid: nil,
                counterPartySubEntityName: nil,
                counterPartySubEntityIdentifier: nil,
                counterPartySubEntitySubIdentifier: nil,
                exchangeRate: nil,
                totalFees: nil,
                totalFeeAmount: nil,
                reference: "Test",
                country: .GB,
                spendingCategory: .OTHER,
                userNote: nil,
                roundUp: nil,
                hasAttachment: false,
                hasReceipt: false,
                batchPaymentDetails: nil
            ),
            FeedItem(
                feedItemUid: UUID(),
                categoryUid: UUID(),
                amount: CurrencyAndAmount(
                    currency: .GBP,
                    minorUnits: 435
                ),
                sourceAmount: CurrencyAndAmount(
                    currency: .GBP,
                    minorUnits: 435
                ),
                direction: .OUT,
                updatedAt: Date(),
                transactionTime: Date(),
                settlementTime: nil,
                retryAllocationUntilTime: Date(),
                source: .MASTER_CARD,
                sourceSubType: nil,
                status: .PENDING,
                transactingApplicationUserUid: UUID(),
                counterPartyType: .CUSTOMER,
                counterPartyName: "Sainsbury's Croydon",
                counterPartySubEntityUid: nil,
                counterPartySubEntityName: nil,
                counterPartySubEntityIdentifier: nil,
                counterPartySubEntitySubIdentifier: nil,
                exchangeRate: nil,
                totalFees: nil,
                totalFeeAmount: nil,
                reference: "Test",
                country: .GB,
                spendingCategory: .OTHER,
                userNote: nil,
                roundUp: nil,
                hasAttachment: false,
                hasReceipt: false,
                batchPaymentDetails: nil
            ),
            FeedItem(
                feedItemUid: UUID(),
                categoryUid: UUID(),
                amount: CurrencyAndAmount(
                    currency: .GBP,
                    minorUnits: 435
                ),
                sourceAmount: CurrencyAndAmount(
                    currency: .GBP,
                    minorUnits: 435
                ),
                direction: .OUT,
                updatedAt: Date(),
                transactionTime: Date(),
                settlementTime: nil,
                retryAllocationUntilTime: Date(),
                source: .MASTER_CARD,
                sourceSubType: nil,
                status: .DECLINED,
                transactingApplicationUserUid: UUID(),
                counterPartyType: .CUSTOMER,
                counterPartyName: "Sainsbury's Croydon",
                counterPartySubEntityUid: nil,
                counterPartySubEntityName: nil,
                counterPartySubEntityIdentifier: nil,
                counterPartySubEntitySubIdentifier: nil,
                exchangeRate: nil,
                totalFees: nil,
                totalFeeAmount: nil,
                reference: "Test",
                country: .GB,
                spendingCategory: .OTHER,
                userNote: nil,
                roundUp: nil,
                hasAttachment: false,
                hasReceipt: false,
                batchPaymentDetails: nil
            ),
            FeedItem(
                feedItemUid: UUID(),
                categoryUid: UUID(),
                amount: CurrencyAndAmount(
                    currency: .GBP,
                    minorUnits: 435
                ),
                sourceAmount: CurrencyAndAmount(
                    currency: .GBP,
                    minorUnits: 435
                ),
                direction: .IN,
                updatedAt: Date(),
                transactionTime: Date(),
                settlementTime: nil,
                retryAllocationUntilTime: Date(),
                source: .MASTER_CARD,
                sourceSubType: nil,
                status: .REFUNDED,
                transactingApplicationUserUid: UUID(),
                counterPartyType: .CUSTOMER,
                counterPartyName: "Sainsbury's Croydon",
                counterPartySubEntityUid: nil,
                counterPartySubEntityName: nil,
                counterPartySubEntityIdentifier: nil,
                counterPartySubEntitySubIdentifier: nil,
                exchangeRate: nil,
                totalFees: nil,
                totalFeeAmount: nil,
                reference: "Test",
                country: .GB,
                spendingCategory: .OTHER,
                userNote: nil,
                roundUp: nil,
                hasAttachment: false,
                hasReceipt: false,
                batchPaymentDetails: nil
            ),
        ]
            
        // When
        let actual = CurrencyAndAmount.roundUpAmount(feedItems: feedItems)
        
        // Then
        XCTAssertEqual(actual, expected)
    }
    
    func test_givenExistingRoundUpFeedItemEntry_whenRoundingUpArray_thenCorrectValueReturned() {
        // Setup
        let expected = CurrencyAndAmount(
            currency: CurrencyType.GBP,
            minorUnits: 65
        )
        
        // Given
        let feedItems = [
            FeedItem(
                feedItemUid: UUID(),
                categoryUid: UUID(),
                amount: CurrencyAndAmount(
                    currency: .GBP,
                    minorUnits: 435
                ),
                sourceAmount: CurrencyAndAmount(
                    currency: .GBP,
                    minorUnits: 435
                ),
                direction: .OUT,
                updatedAt: Date(),
                transactionTime: Date(),
                settlementTime: nil,
                retryAllocationUntilTime: Date(),
                source: .MASTER_CARD,
                sourceSubType: nil,
                status: .SETTLED,
                transactingApplicationUserUid: UUID(),
                counterPartyType: .CUSTOMER,
                counterPartyName: "Sainsbury's Croydon",
                counterPartySubEntityUid: nil,
                counterPartySubEntityName: nil,
                counterPartySubEntityIdentifier: nil,
                counterPartySubEntitySubIdentifier: nil,
                exchangeRate: nil,
                totalFees: nil,
                totalFeeAmount: nil,
                reference: "Test",
                country: .GB,
                spendingCategory: .OTHER,
                userNote: nil,
                roundUp: nil,
                hasAttachment: false,
                hasReceipt: false,
                batchPaymentDetails: nil
            ),
            FeedItem(
                feedItemUid: UUID(),
                categoryUid: UUID(),
                amount: CurrencyAndAmount(
                    currency: .GBP,
                    minorUnits: 435
                ),
                sourceAmount: CurrencyAndAmount(
                    currency: .GBP,
                    minorUnits: 435
                ),
                direction: .OUT,
                updatedAt: Date(),
                transactionTime: Date(),
                settlementTime: nil,
                retryAllocationUntilTime: Date(),
                source: .MASTER_CARD,
                sourceSubType: nil,
                status: .PENDING,
                transactingApplicationUserUid: UUID(),
                counterPartyType: .CUSTOMER,
                counterPartyName: "Sainsbury's Croydon",
                counterPartySubEntityUid: nil,
                counterPartySubEntityName: nil,
                counterPartySubEntityIdentifier: nil,
                counterPartySubEntitySubIdentifier: nil,
                exchangeRate: nil,
                totalFees: nil,
                totalFeeAmount: nil,
                reference: "Test",
                country: .GB,
                spendingCategory: .OTHER,
                userNote: nil,
                roundUp: AssociatedFeedRoundUp(
                    goalCategoryUid: UUID(),
                    amount: CurrencyAndAmount(
                        currency: .GBP,
                        minorUnits: 400
                    )
                ),
                hasAttachment: false,
                hasReceipt: false,
                batchPaymentDetails: nil
            ),
            FeedItem(
                feedItemUid: UUID(),
                categoryUid: UUID(),
                amount: CurrencyAndAmount(
                    currency: .GBP,
                    minorUnits: 435
                ),
                sourceAmount: CurrencyAndAmount(
                    currency: .GBP,
                    minorUnits: 435
                ),
                direction: .OUT,
                updatedAt: Date(),
                transactionTime: Date(),
                settlementTime: nil,
                retryAllocationUntilTime: Date(),
                source: .MASTER_CARD,
                sourceSubType: nil,
                status: .DECLINED,
                transactingApplicationUserUid: UUID(),
                counterPartyType: .CUSTOMER,
                counterPartyName: "Sainsbury's Croydon",
                counterPartySubEntityUid: nil,
                counterPartySubEntityName: nil,
                counterPartySubEntityIdentifier: nil,
                counterPartySubEntitySubIdentifier: nil,
                exchangeRate: nil,
                totalFees: nil,
                totalFeeAmount: nil,
                reference: "Test",
                country: .GB,
                spendingCategory: .OTHER,
                userNote: nil,
                roundUp: nil,
                hasAttachment: false,
                hasReceipt: false,
                batchPaymentDetails: nil
            ),
            FeedItem(
                feedItemUid: UUID(),
                categoryUid: UUID(),
                amount: CurrencyAndAmount(
                    currency: .GBP,
                    minorUnits: 435
                ),
                sourceAmount: CurrencyAndAmount(
                    currency: .GBP,
                    minorUnits: 435
                ),
                direction: .IN,
                updatedAt: Date(),
                transactionTime: Date(),
                settlementTime: nil,
                retryAllocationUntilTime: Date(),
                source: .MASTER_CARD,
                sourceSubType: nil,
                status: .REFUNDED,
                transactingApplicationUserUid: UUID(),
                counterPartyType: .CUSTOMER,
                counterPartyName: "Sainsbury's Croydon",
                counterPartySubEntityUid: nil,
                counterPartySubEntityName: nil,
                counterPartySubEntityIdentifier: nil,
                counterPartySubEntitySubIdentifier: nil,
                exchangeRate: nil,
                totalFees: nil,
                totalFeeAmount: nil,
                reference: "Test",
                country: .GB,
                spendingCategory: .OTHER,
                userNote: nil,
                roundUp: nil,
                hasAttachment: false,
                hasReceipt: false,
                batchPaymentDetails: nil
            ),
        ]
            
        // When
        let actual = CurrencyAndAmount.roundUpAmount(feedItems: feedItems)
        
        // Then
        XCTAssertEqual(actual, expected)
    }
}
