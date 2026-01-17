//
//  AssociatedFeedRoundUpDto.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 31/12/2025.
//

import Foundation

public struct AssociatedFeedRoundUpDto: Codable {
    public let goalCategoryUid: String
    public let amount: CurrencyAndAmountDto
    
    public init(
        goalCategoryUid: String,
        amount: CurrencyAndAmountDto
    ) {
        self.goalCategoryUid = goalCategoryUid
        self.amount = amount
    }
}
