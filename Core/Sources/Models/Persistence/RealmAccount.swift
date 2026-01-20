//
//  RealmAccount.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 31/12/2025.
//

import Foundation
import RealmSwift

/// Represents a persons account held with Starling Bank.
public class RealmAccount: Object {
    /// The unique identifier for the account. This is provided by Starling Bank. This is
    /// obtained by querying the Accounts endpoint and assigned from `accountUid`.
    @Persisted(primaryKey: true) public var uuid: UUID
    
    /// The type this account is. This is ascertained from the `AccountType` enum as
    /// the ordinal value.
    @Persisted public var accountType: Int
    
    /// Categories are the "subdomains" for the account. The default category holds the
    /// main account balance and transactions. Additional accounts hold their own category
    /// UUID.
    @Persisted public var defaultCategory: UUID
    
    /// The currency type this account uses. Typically, this is one of three - GBP, USD or EUR.
    /// This is stored as the ordinal value of the type.
    @Persisted public var currencyType: Int
    
    /// The date of which the account was created.
    @Persisted public var createdAt: Date
    
    /// The name of the account. E.g. "Personal" or "Joint".
    @Persisted public var name: String
    
    @Persisted public var feed: List<RealmFeedItem>
    
    @Persisted public var balance: RealmBalance?
    
    @Persisted public var savingsGoal: RealmSavingsGoal?
    
    public convenience init(
        uuid: UUID,
        accountType: Int,
        defaultCategory: UUID,
        currencyType: Int,
        createdAt: Date,
        name: String,
        feed: List<RealmFeedItem>,
        balance: RealmBalance,
        savingsGoal: RealmSavingsGoal?,
    ) {
        self.init()
        self.uuid = uuid
        self.accountType = accountType
        self.defaultCategory = defaultCategory
        self.currencyType = currencyType
        self.createdAt = createdAt
        self.name = name
        self.feed = feed
        self.balance = balance
        self.savingsGoal = savingsGoal
    }
}
