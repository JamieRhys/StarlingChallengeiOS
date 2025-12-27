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
}
