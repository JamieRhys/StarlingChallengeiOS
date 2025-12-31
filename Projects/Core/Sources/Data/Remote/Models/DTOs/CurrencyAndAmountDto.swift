//
//  CurrencyAndAmountDto.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 31/12/2025.
//

import Foundation

public struct CurrencyAndAmountDto: Codable, Equatable {
    public let currency: String?
    public let minorUnits: String?
}
