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
    
    /// Calculates what the round up amount to the nearest whole currency unit
    /// For example: 51.62 round up to 52.00 which is a difference of 0.38.
    ///
    /// - Returns: a new `CurrencyAndAmount` representing the round-up amount, or nil.
    func roundUpAmount() -> CurrencyAndAmount {
        let remainder = minorUnits % 100
        
        guard remainder != 0 else {
            return CurrencyAndAmount(
                currency: currency,
                minorUnits: 0
            )
        }
        
        return CurrencyAndAmount(
            currency: currency,
            minorUnits: 100 - remainder,
        )
    }
    
    /// Takes an array of `FeedItem`, checks if `roundUp` is nil and calculates the transactions that are outgoing
    /// to get an overall round up amount.
    ///
    /// - Parameter feedItems: The array of `FeedItem`'s to be calculated
    /// - Returns: A `CurrencyAndAmount` with the calculated amount as a `minorUnit`.
    static func roundUpAmount(feedItems: [FeedItem]) -> CurrencyAndAmount {
        var total: Int64 = 0
        
        for feedItem in feedItems {
            if feedItem.roundUp == nil
                && feedItem.direction == .OUT
                && feedItem.status == .SETTLED {
                total += feedItem.amount.roundUpAmount().minorUnits
            }
        }
        
        return CurrencyAndAmount(
            currency: CurrencyType.GBP,
            minorUnits: total
        )
    }
}
