//
//  IndividualDto.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 19/12/2025.
//

import Foundation

/// A Data Transfer Object that represents the individual that holds an account with Starling Bank.
public struct IndividualDto: Codable, Equatable {
    public let title: String?
    public let firstName: String?
    public let lastName: String?
    public let dateOfBirth: String?
    public let email: String?
    public let phone: String?
    
    public init(
        title: String?,
        firstName: String?,
        lastName: String?,
        dateOfBirth: String?,
        email: String?,
        phone: String?,
    ) {
        self.title = title
        self.firstName = firstName
        self.lastName = lastName
        self.dateOfBirth = dateOfBirth
        self.email = email
        self.phone = phone
    }
}
