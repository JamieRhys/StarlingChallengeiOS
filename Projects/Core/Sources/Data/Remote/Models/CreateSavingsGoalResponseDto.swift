//
//  CreateSavingsGoalResponseDto.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 16/01/2026.
//

import Foundation

public struct CreateSavingsGoalResponseDto: Codable {
    public let savingsGoalUid: String
    public let success: Bool
    
    public init(savingsGoalUid: String, success: Bool) {
        self.savingsGoalUid = savingsGoalUid
        self.success = success
    }
}
