//
//  AccountType.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 31/12/2025.
//

import Foundation

/// An enum class that represents the different types of accounts that a Starling Bank customer can hold
public enum AccountType: Int, CaseIterable, Equatable {
    case PRIMARY
    case ADDITIONAL
    case loan
    case FIXED_TERM_DEPOSIT
    case SAVINGS
    
    public static func ==(lhs: AccountType, rhs: AccountType) -> Bool {
        return lhs.rawValue == rhs.rawValue
    }
}
