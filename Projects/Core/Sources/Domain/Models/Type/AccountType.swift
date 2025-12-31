//
//  AccountType.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 31/12/2025.
//

import Foundation

/// An enum class that represents the different types of accounts that a Starling Bank customer can hold
public enum AccountType: Int, CaseIterable {
    case primary
    case additional
    case loan
    case fixedTermDeposit
    case savings
}
