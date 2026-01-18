//
//  StateType.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 18/01/2026.
//

import Foundation

public enum StateType: Int, CaseIterable {
    case CREATING
    case ACTIVE
    case ARCHIVING
    case ARCHIVED
    case RESTORING
    case PENDING
}
