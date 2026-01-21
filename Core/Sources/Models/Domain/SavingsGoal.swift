//
//  SavingsGoal.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 18/01/2026.
//

import Foundation

public struct SavingsGoal: Equatable {
    public let savingsGoalUid: UUID
    public let name: String
    public let target: CurrencyAndAmount?
    public let totalSaved: CurrencyAndAmount
    public let savedPercentage: Int
    public let state: StateType
    
    public init(
        savingsGoalUid: UUID,
        name: String,
        target: CurrencyAndAmount?,
        totalSaved: CurrencyAndAmount,
        savedPercentage: Int,
        state: StateType
    ) {
        self.savingsGoalUid = savingsGoalUid
        self.name = name
        self.target = target
        self.totalSaved = totalSaved
        self.savedPercentage = savedPercentage
        self.state = state
    }
    
    public static func ==(lhs: SavingsGoal, rhs: SavingsGoal) -> Bool {
        return lhs.savingsGoalUid == rhs.savingsGoalUid &&
        lhs.name == rhs.name &&
        lhs.target == rhs.target &&
        lhs.totalSaved == rhs.totalSaved &&
        lhs.savedPercentage == rhs.savedPercentage &&
        lhs.state == rhs.state
    }
}
