//
//  FeedItem.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 31/12/2025.
//

import Foundation

public struct FeedItem: Equatable {
    public let feedItemUid: UUID
    public let categoryUid: UUID
    public let amount: CurrencyAndAmount
    public let sourceAmount: CurrencyAndAmount
    public let direction: DirectionType
    public let updatedAt: Date
    public let transactionTime: Date
    public let settlementTime: Date?
    public let retryAllocationUntilTime: Date?
    public let source: SourceType
    public let sourceSubType: SourceSubType?
    public let status: StatusType
    public let transactingApplicationUserUid: UUID?
    public let counterPartyType: CounterPartyType
    public let counterPartyName: String
    public let counterPartySubEntityUid: UUID?
    public let counterPartySubEntityName: String?
    public let counterPartySubEntityIdentifier: String?
    public let counterPartySubEntitySubIdentifier: String?
    public let exchangeRate: Int?
    public let totalFees: Int?
    public let totalFeeAmount: CurrencyAndAmount?
    public let reference: String
    public let country: CountryType
    public let spendingCategory: SpendingCategoryType
    public let userNote: String?
    public let roundUp: AssociatedFeedRoundUp?
    public let hasAttachment: Bool
    public let hasReceipt: Bool
    public let batchPaymentDetails: BatchPaymentDetails?
    
    public init(
        feedItemUid: UUID,
        categoryUid: UUID,
        amount: CurrencyAndAmount,
        sourceAmount: CurrencyAndAmount,
        direction: DirectionType,
        updatedAt: Date,
        transactionTime: Date,
        settlementTime: Date?,
        retryAllocationUntilTime: Date?,
        source: SourceType,
        sourceSubType: SourceSubType?,
        status: StatusType,
        transactingApplicationUserUid: UUID?,
        counterPartyType: CounterPartyType,
        counterPartyName: String,
        counterPartySubEntityUid: UUID?,
        counterPartySubEntityName: String?,
        counterPartySubEntityIdentifier: String?,
        counterPartySubEntitySubIdentifier: String?,
        exchangeRate: Int?,
        totalFees: Int?,
        totalFeeAmount: CurrencyAndAmount?,
        reference: String,
        country: CountryType,
        spendingCategory: SpendingCategoryType,
        userNote: String?,
        roundUp: AssociatedFeedRoundUp?,
        hasAttachment: Bool,
        hasReceipt: Bool,
        batchPaymentDetails: BatchPaymentDetails?,
    ) {
        self.feedItemUid = feedItemUid
        self.categoryUid = categoryUid
        self.amount = amount
        self.sourceAmount = sourceAmount
        self.direction = direction
        self.updatedAt = updatedAt
        self.transactionTime = transactionTime
        self.settlementTime = settlementTime
        self.retryAllocationUntilTime = retryAllocationUntilTime
        self.source = source
        self.sourceSubType = sourceSubType
        self.status = status
        self.transactingApplicationUserUid = transactingApplicationUserUid
        self.counterPartyType = counterPartyType
        self.counterPartyName = counterPartyName
        self.counterPartySubEntityUid = counterPartySubEntityUid
        self.counterPartySubEntityName = counterPartySubEntityName
        self.counterPartySubEntityIdentifier = counterPartySubEntityIdentifier
        self.counterPartySubEntitySubIdentifier = counterPartySubEntitySubIdentifier
        self.exchangeRate = exchangeRate
        self.totalFees = totalFees
        self.totalFeeAmount = totalFeeAmount
        self.reference = reference
        self.country = country
        self.spendingCategory = spendingCategory
        self.userNote = userNote
        self.roundUp = roundUp
        self.hasAttachment = hasAttachment
        self.hasReceipt = hasReceipt
        self.batchPaymentDetails = batchPaymentDetails
    }
    
    public static func ==(lhs: FeedItem, rhs: FeedItem) -> Bool {
        return lhs.feedItemUid == rhs.feedItemUid &&
        lhs.categoryUid == rhs.categoryUid &&
        lhs.amount == rhs.amount &&
        lhs.sourceAmount == rhs.sourceAmount &&
        lhs.direction == rhs.direction &&
        lhs.updatedAt == rhs.updatedAt &&
        lhs.transactionTime == rhs.transactionTime &&
        lhs.settlementTime == rhs.settlementTime &&
        lhs.retryAllocationUntilTime == rhs.retryAllocationUntilTime &&
        lhs.source == rhs.source &&
        lhs.sourceSubType == rhs.sourceSubType &&
        lhs.status == rhs.status &&
        lhs.transactingApplicationUserUid == rhs.transactingApplicationUserUid &&
        lhs.counterPartyName == rhs.counterPartyName &&
        lhs.counterPartyType == rhs.counterPartyType &&
        lhs.counterPartySubEntityUid == rhs.counterPartySubEntityUid &&
        lhs.counterPartySubEntityName == rhs.counterPartySubEntityName &&
        lhs.counterPartySubEntityIdentifier == rhs.counterPartySubEntityIdentifier &&
        lhs.counterPartySubEntitySubIdentifier == rhs.counterPartySubEntitySubIdentifier &&
        lhs.exchangeRate == rhs.exchangeRate &&
        lhs.totalFees == rhs.totalFees &&
        lhs.totalFeeAmount == rhs.totalFeeAmount &&
        lhs.reference == rhs.reference &&
        lhs.country == rhs.country &&
        lhs.spendingCategory == rhs.spendingCategory &&
        lhs.userNote == rhs.userNote &&
        lhs.roundUp == rhs.roundUp &&
        lhs.hasAttachment == rhs.hasAttachment &&
        lhs.hasReceipt == rhs.hasReceipt
    }
}
