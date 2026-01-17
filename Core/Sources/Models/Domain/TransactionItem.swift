//
//  TransactionItem.swift
//  Home
//
//  Created by Jamie-Rhys Edwards on 13/01/2026.
//

import Foundation

public struct TransactionItem: Hashable {
    public let id: UUID
    public let name: String
    public let amount: String
    public let transactionTime: String
    public let spendingCategory: String
    public let direction: DirectionType
    public let status: StatusType
    
    public func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
    
    public static func ==(lhs: TransactionItem, rhs: TransactionItem) -> Bool {
        return lhs.id == rhs.id
    }
}
