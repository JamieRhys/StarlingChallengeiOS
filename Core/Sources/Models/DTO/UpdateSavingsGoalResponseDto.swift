//
//  UpdateSavingsGoalResponse.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 21/01/2026.
//

import Foundation

public struct UpdateSavingsGoalResponseDto: Codable, Equatable {
    public let savingsGoalUid: String
    public let success: Bool
    
    public init(savingsGoalUid: String, success: Bool) {
        self.savingsGoalUid = savingsGoalUid
        self.success = success
    }
}
