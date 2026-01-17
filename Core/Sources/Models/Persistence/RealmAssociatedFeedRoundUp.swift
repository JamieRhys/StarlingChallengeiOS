//
//  RealmAssociatedFeedRoundUp.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 01/01/2026.
//

import Foundation
import RealmSwift

public class RealmAssociatedFeedRoundUp: EmbeddedObject {
    @Persisted public var goalCategoryUid: UUID
    @Persisted public var amount: RealmCurrencyAndAmount?
    
    public convenience init(goalCategoryUid: UUID, amount: RealmCurrencyAndAmount) {
        self.init()
        self.goalCategoryUid = goalCategoryUid
        self.amount = amount
    }
}
