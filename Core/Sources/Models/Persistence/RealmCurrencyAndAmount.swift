//
//  RealmCurrencyAndAmount.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 31/12/2025.
//

import Foundation
import RealmSwift

/// Represents the currency and amount of a transaction or finance object thoughout the application.
///
/// Because this is only ever associated with a parent object, it implements `EmbeddedObject`.
public class RealmCurrencyAndAmount: EmbeddedObject {
    /// The currency type in ordinal value form.
    @Persisted public var currency: Int
    
    /// The amount in minor unit form. This will allow for an easier interface when dealing with
    /// different currencies.
    @Persisted public var minorUnits: Int64
    
    public convenience init(currency: Int, minorUnits: Int64) {
        self.init()
        self.currency = currency
        self.minorUnits = minorUnits
    }
    
    public static func ==(lhs: RealmCurrencyAndAmount, rhs: RealmCurrencyAndAmount) -> Bool {
        return (lhs.currency == rhs.currency) &&
        (lhs.minorUnits == rhs.minorUnits)
    }
}
