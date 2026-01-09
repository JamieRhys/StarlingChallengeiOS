//
//  AssociatedFeedRoundUp.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 31/12/2025.
//

import Foundation

public struct AssociatedFeedRoundUp: Equatable {
    public let goalCategoryUid: UUID
    public let amount: CurrencyAndAmount
    
    public init(goalCategoryUid: UUID, amount: CurrencyAndAmount) {
        self.goalCategoryUid = goalCategoryUid
        self.amount = amount
    }
}
