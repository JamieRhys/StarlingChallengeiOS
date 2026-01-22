//
//  TopUpRequestDto.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 22/01/2026.
//

import Foundation

public struct TopUpRequestDto: Codable {
    public let amount: CurrencyAndAmountDto
    public let reference: String
    
    public init(amount: CurrencyAndAmountDto, reference: String) {
        self.amount = amount
        self.reference = reference
    }
}
