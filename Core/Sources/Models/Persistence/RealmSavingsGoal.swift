//
//  RealmSavingsGoal.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 18/01/2026.
//

import Foundation
import RealmSwift

public class RealmSavingsGoal: Object {
    @Persisted public var uuid: UUID
    
    @Persisted public var name: String
    
    @Persisted public var target: RealmCurrencyAndAmount?
    
    @Persisted public var totalSaved: RealmCurrencyAndAmount?
    
    @Persisted public var savedPercentage: Int
    
    @Persisted public var state: Int
    
    public convenience init(
        uuid: UUID,
        name: String,
        target: RealmCurrencyAndAmount?,
        totalSaved: RealmCurrencyAndAmount?,
        savedPercentage: Int,
        state: Int,
    ) {
        self.init()
        self.uuid = uuid
        self.name = name
        self.target = target
        self.totalSaved = totalSaved
        self.savedPercentage = savedPercentage
        self.state = state
    }
}
