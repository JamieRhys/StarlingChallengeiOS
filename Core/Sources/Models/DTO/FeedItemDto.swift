//
//  FeedItemDto.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 31/12/2025.
//

import Foundation

public struct FeedItemDto: Codable {
    public let feedItemUid: String
    public let categoryUid: String
    public let amount: CurrencyAndAmountDto
    public let sourceAmount: CurrencyAndAmountDto
    public let direction: String
    public let updatedAt: String
    public let transactionTime: String
    public let settlementTime: String?
    public let retryAllocationUntilTime: String?
    public let source: String
    public let sourceSubType: String?
    public let status: String
    public let transactingApplicationUserUid: String?
    public let counterPartyType: String
    public let counterPartyName: String
    public let counterPartySubEntityUid: String?
    public let counterPartySubEntityName: String?
    public let counterPartySubEntityIdentifier: String?
    public let counterPartySubEntitySubIdentifier: String?
    public let exchangeRate: Int?
    public let totalFees: Int?
    public let totalFeeAmount: CurrencyAndAmountDto?
    public let reference: String
    public let country: String
    public let spendingCategory: String
    public let userNote: String?
    public let roundUp: AssociatedFeedRoundUpDto?
    public let hasAttachment: Bool
    public let hasReceipt: Bool
    public let batchPaymentDetails: BatchPaymentDetailsDto?
    
    public init(
        feedItemUid: String,
        categoryUid: String,
        amount: CurrencyAndAmountDto,
        sourceAmount: CurrencyAndAmountDto,
        direction: String,
        updatedAt: String,
        transactionTime: String,
        settlementTime: String,
        retryAllocationUntilTime: String?,
        source: String,
        sourceSubType: String?,
        status: String,
        transactingApplicationUserUid: String?,
        counterPartyType: String,
        counterPartyName: String,
        counterPartySubEntityUid: String?,
        counterPartySubEntityName: String?,
        counterPartySubEntityIdentifier: String?,
        counterPartySubEntitySubIdentifier: String?,
        exchangeRate: Int?,
        totalFees: Int?,
        totalFeeAmount: CurrencyAndAmountDto?,
        reference: String,
        country: String,
        spendingCategory: String,
        userNote: String?,
        roundUp: AssociatedFeedRoundUpDto?,
        hasAttachment: Bool,
        hasReceipt: Bool,
        batchPaymentDetails: BatchPaymentDetailsDto?,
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
}

public struct FeedResponseDto: Codable {
    public let feedItems: [FeedItemDto]
    
    public init(feedItems: [FeedItemDto]) {
        self.feedItems = feedItems
    }
}
