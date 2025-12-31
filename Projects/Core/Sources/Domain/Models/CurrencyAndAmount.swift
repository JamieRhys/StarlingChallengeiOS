//
//  CurrencyAndAmount.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 31/12/2025.
//

import Foundation

public struct CurrencyAndAmount: Equatable {
    public let currency: CurrencyType
    public let minorUnits: Int64
    
    public init(currency: CurrencyType, minorUnits: Int64) {
        self.currency = currency
        self.minorUnits = minorUnits
    }
}
