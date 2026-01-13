//
//  TransactionItem.swift
//  Home
//
//  Created by Jamie-Rhys Edwards on 13/01/2026.
//

import Foundation
import Core

struct TransactionItem: Hashable {
    let id: UUID
    let name: String
    let amount: String
    let transactionTime: String
    let spendingCategory: String
    let direction: DirectionType
    let status: StatusType
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
    
    static func ==(lhs: TransactionItem, rhs: TransactionItem) -> Bool {
        return lhs.id == rhs.id
    }
}
