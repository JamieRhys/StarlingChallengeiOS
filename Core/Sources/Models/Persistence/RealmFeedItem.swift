//
//  RealmFeedItem.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 31/12/2025.
//

import Foundation
import RealmSwift

public class RealmFeedItem: Object {
    @Persisted(primaryKey: true) public var feedItemUid: UUID
    @Persisted public var categoryUid: UUID
    @Persisted public var amount: RealmCurrencyAndAmount?
    @Persisted public var sourceAmount: RealmCurrencyAndAmount?
    @Persisted public var direction: Int
    @Persisted public var updatedAt: Date
    @Persisted public var transactionTime: Date
    @Persisted public var settlementTime: Date?
    @Persisted public var retryAllocationUntilTime: Date?
    @Persisted public var source: Int
    @Persisted public var sourceSubType: Int?
    @Persisted public var status: Int
    @Persisted public var transactingApplicationuserUid: UUID?
    @Persisted public var counterPartyType: Int
    @Persisted public var counterPartyName: String
    @Persisted public var counterPartySubEntityUid: UUID?
    @Persisted public var counterPartySubEntityName: String?
    @Persisted public var counterPartySubEntityIdentifier: String?
    @Persisted public var counterPartySubEntitySubIdentifier: String?
    @Persisted public var exchangeRate: Int?
    @Persisted public var totalFees: Int?
    @Persisted public var totalFeeAmount: RealmCurrencyAndAmount?
    @Persisted public var reference: String
    @Persisted public var country: Int
    @Persisted public var spendingCategory: Int
    @Persisted public var userNote: String?
    @Persisted public var roundUp: RealmAssociatedFeedRoundUp?
    @Persisted public var hasAttachement: Bool
    @Persisted public var hasReceipt: Bool
    
    public convenience init(
        feedItemUid: UUID,
        categoryUid: UUID,
        amount: RealmCurrencyAndAmount?,
        sourceAmount: RealmCurrencyAndAmount?,
        direction: Int,
        updatedAt: Date,
        transactionTime: Date,
        settlementTime: Date?,
        retryAllocationUntilTime: Date?,
        source: Int,
        sourceSubType: Int?,
        status: Int,
        transactingApplicationuserUid: UUID?,
        counterPartyType: Int,
        counterPartyName: String,
        counterPartySubEntityUid: UUID?,
        counterPartySubEntityName: String?,
        counterPartySubEntityIdentifier: String?,
        counterPartySubEntitySubIdentifier: String?,
        exchangeRate: Int?,
        totalFees: Int?,
        totalFeeAmount: RealmCurrencyAndAmount?,
        reference: String,
        country: Int,
        spendingCategory: Int,
        userNote: String?,
        roundUp: RealmAssociatedFeedRoundUp? = nil,
        hasAttachement: Bool,
        hasReceipt: Bool
    ) {
        self.init()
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
        self.transactingApplicationuserUid = transactingApplicationuserUid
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
        self.hasAttachement = hasAttachement
        self.hasReceipt = hasReceipt
    }
}
