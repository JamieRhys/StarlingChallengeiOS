//
//  RealmBalance.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 08/01/2026.
//

import RealmSwift

public final class RealmBalance: Object {
    @Persisted public var clearedBalance: RealmCurrencyAndAmount?
    @Persisted public var effectiveBalance: RealmCurrencyAndAmount?
    @Persisted public var pendingTransactions: RealmCurrencyAndAmount?
    
    public convenience init(
        clearedBalance: RealmCurrencyAndAmount?,
        effectiveBalance: RealmCurrencyAndAmount?,
        pendingTransactions: RealmCurrencyAndAmount?
    ) {
        self.init()
        self.clearedBalance = clearedBalance
        self.effectiveBalance = effectiveBalance
        self.pendingTransactions = pendingTransactions
    }
    
    public static func ==(lhs: RealmBalance, rhs: RealmBalance) -> Bool {
        return lhs.clearedBalance == rhs.clearedBalance &&
               lhs.effectiveBalance == rhs.effectiveBalance &&
               lhs.pendingTransactions == rhs.pendingTransactions
    }
}
