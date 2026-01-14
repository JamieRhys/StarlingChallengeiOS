//
//  TransactionDateRange.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 14/01/2026.
//

import Foundation

public struct TransactionDateRange {
    public let minDate: Date
    public let maxDate: Date
    
    public init(minDate: Date, maxDate: Date) {
        self.minDate = minDate
        self.maxDate = maxDate
    }
}
