//
//  AccountHolderDto.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 23/12/2025.
//

import Foundation

/// Data Transfer Object that represents the Account Holder information with Starling Bank
public struct AccountHolderDto: Codable, Equatable {
    public let accountHolderUid: String?
    public let accountHolderType: String?
    
    public init(
        accountHolderUid: String?,
        accountHolderType: String?
    ) {
        self.accountHolderUid = accountHolderUid
        self.accountHolderType = accountHolderType
    }
}
