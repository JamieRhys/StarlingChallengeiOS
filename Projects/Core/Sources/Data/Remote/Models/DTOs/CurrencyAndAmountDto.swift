//
//  CurrencyAndAmountDto.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 31/12/2025.
//

import Foundation

public struct CurrencyAndAmountDto: Codable, Equatable {
    public let currency: String
    public let minorUnits: Int64
    
    public init(currency: String, minorUnits: Int64) {
        self.currency = currency
        self.minorUnits = minorUnits
    }
}
