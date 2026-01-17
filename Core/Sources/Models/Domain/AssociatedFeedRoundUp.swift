//
//  AssociatedFeedRoundUp.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 12/01/2026.
//

import Foundation

public struct AssociatedFeedRoundUp: Equatable {
    public let goalCategoryUid: UUID
    public let amount: CurrencyAndAmount
    
    public init(
        goalCategoryUid: UUID,
        amount: CurrencyAndAmount
    ) {
        self.goalCategoryUid = goalCategoryUid
        self.amount = amount
    }
    
    public static func ==(lhs: AssociatedFeedRoundUp, rhs: AssociatedFeedRoundUp) -> Bool {
        return lhs.goalCategoryUid == rhs.goalCategoryUid &&
        lhs.amount == rhs.amount
    }
}
