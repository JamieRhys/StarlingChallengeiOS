//
//  AccountDto.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 31/12/2025.
//

import Foundation

/// A Data Transfer Object that represents an account held with Starling Bank.
public struct AccountDto: Codable, Equatable {
    public let accountUid: String
    public let accountType: String
    public let defaultCategory: String
    public let currency: String
    public let createdAt: String
    public let name: String
    
    public init(
        accountUid: String,
        accountType: String,
        defaultCategory: String,
        currency: String,
        createdAt: String,
        name: String,
    ) {
        self.accountUid = accountUid
        self.accountType = accountType
        self.defaultCategory = defaultCategory
        self.currency = currency
        self.createdAt = createdAt
        self.name = name
    }
    
    public static func ==(lhs: AccountDto, rhs: AccountDto) -> Bool {
        return lhs.accountUid == rhs.accountUid &&
        lhs.accountType == rhs.accountType &&
        lhs.defaultCategory == rhs.defaultCategory &&
        lhs.currency == rhs.currency &&
        lhs.createdAt == rhs.createdAt &&
        lhs.name == rhs.name
    }
}

public struct AccountsResponseDto: Codable, Equatable {
    public let accounts: [AccountDto]
    
    public init(accounts: [AccountDto]) {
        self.accounts = accounts
    }
}
