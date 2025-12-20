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
}
