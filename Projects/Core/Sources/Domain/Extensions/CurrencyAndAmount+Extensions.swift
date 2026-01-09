//
//  CurrencyAndAmount+Extensions.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 09/01/2026.
//

import Foundation

public extension CurrencyAndAmount {
    /// Formats the `minorUnits` into a `String` type that can be displayed to the user
    /// e.g. £1,533.22, $2,453.00 and €2,455.62
    var formattedBalance: String {
        let balance = Decimal(minorUnits) / 100
        return balance.formatted(.currency(code: currency.toString()))
    }
}
