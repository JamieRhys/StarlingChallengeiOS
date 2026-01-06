//
//  Individual.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 22/12/2025.
//

import Foundation

public struct AccountHolder: Equatable {
    public let uuid: UUID
    public let title: String
    public let firstName: String
    public let lastName: String
    public let dateOfBirth: Date
    public let email: String
    public let phone: String
    public let accountType: AccountHolderType
    public let accounts: [Account]
    
    public init(
        uuid: UUID,
        title: String,
        firstName: String,
        lastName: String,
        dateOfBirth: Date,
        email: String,
        phone: String,
        accountType: AccountHolderType,
        accounts: [Account],
    ) {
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
