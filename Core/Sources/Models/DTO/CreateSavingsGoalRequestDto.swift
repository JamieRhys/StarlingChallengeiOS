//
//  CreateSavingsGoalRequestDto.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 16/01/2026.
//

import Foundation

public struct CreateSavingsGoalRequestDto: Codable {
    public let name: String
    public let currency: String
    public let target: CurrencyAndAmountDto
    public let photo: String?
    
    public init(name: String, currency: String) {
        self.name = name
        self.currency = currency
        self.target = CurrencyAndAmountDto(
            currency: CurrencyType.GBP.toString(),
            minorUnits: 0
        )
        self.photo = nil
    }
}
