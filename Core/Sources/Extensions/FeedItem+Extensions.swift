//
//  FeedItem+Extensions.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 14/01/2026.
//

import Foundation

public extension FeedItem {
    func convertToTransactionItem() -> TransactionItem {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "d MMM '@' HH:mm"
        
        return TransactionItem(
            id: feedItemUid,
            name: counterPartyName,
            amount: amount.formattedBalance,
            transactionTime: dateFormatter.string(from: transactionTime),
            spendingCategory: spendingCategory.toString(),
            direction: direction,
            status: status,
        )
    }
}
