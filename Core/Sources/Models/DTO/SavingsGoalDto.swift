//
//  SavingsGoalDto.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 16/01/2026.
//

import Foundation

/// Represents a Savings Goal space held in Starling Bank.
public struct SavingsGoalDto: Codable, Equatable {
    public let savingsGoalUid: String
    public let name: String
    public let target: CurrencyAndAmountDto?
    public let totalSaved: CurrencyAndAmountDto?
    public let savedPercentage: Int?
    public let state: String
    
    public init(
        savingsGoalUid: String,
        name: String,
        target: CurrencyAndAmountDto?,
        totalSaved: CurrencyAndAmountDto?,
        savedPercentage: Int?,
        state: String
    ) {
        self.savingsGoalUid = savingsGoalUid
        self.name = name
        self.target = target
        self.totalSaved = totalSaved
        self.savedPercentage = savedPercentage
        self.state = state
    }
}
