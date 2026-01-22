//
//  SavingsGoalTransferResponseDto.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 22/01/2026.
//

import Foundation

public struct SavingsGoalTransferResponseDto: Codable, Equatable {
    public let transferUid: String
    public let success: Bool
    
    public init(transferUid: String, success: Bool) {
        self.transferUid = transferUid
        self.success = success
    }
}
