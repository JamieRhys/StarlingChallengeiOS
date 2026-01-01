//
//  RealmIndividual.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 22/12/2025.
//

import Foundation
import RealmSwift

/// Represents a person that holds an ccount with Starling Bank.
public class RealmAccountHolder: Object {
    /// The unique identifier provided by Starling Bank. This is obtained by querying the Account Holder
    /// endpoint and is assigned from `accountHolderUid`.
    @Persisted(primaryKey: true) public var uuid: UUID
    /// The persons title (e.g. Mr, Miss, Mrs, Dr, etc).
    @Persisted public var title: String
    /// The persons first name
    @Persisted public var firstName: String
    /// The persons last name
    @Persisted public var lastName: String
    /// The persons date of birth as a `Date` type
    @Persisted public var dateOfBirth: Date
    /// The persons email address.
    @Persisted public var email: String
    /// The persons mobile phone number.
    @Persisted public var phone: String
    /// The type of account the individual holds with the bank as its
    /// ordinal value.
    @Persisted public var accountType: Int
    
    /// A list of all accounts held by this individual.
    @Persisted public var accounts: List<RealmAccount>
    
    public convenience init(
        uuid: UUID,
        title: String,
        firstName: String,
        lastName: String,
        dateOfBirth: Date,
        email: String,
        phone: String,
        accountType: Int,
        accounts: List<RealmAccount>
    ) {
        self.init()
        self.uuid = uuid
        self.title = title
        self.firstName = firstName
        self.lastName = lastName
        self.dateOfBirth = dateOfBirth
        self.email = email
        self.phone = phone
        self.accountType = accountType
        self.accounts = accounts
    }
}
