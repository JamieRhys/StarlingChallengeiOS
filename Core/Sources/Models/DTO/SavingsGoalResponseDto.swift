//
//  SavingsGoalResponseDto.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 16/01/2026.
//

import Foundation

public struct SavingsGoalResponseDto: Codable {
    public let savingsGoalList: [SavingsGoalDto]
    
    public init(savingsGoalList: [SavingsGoalDto]) {
        self.savingsGoalList = savingsGoalList
    }
}
