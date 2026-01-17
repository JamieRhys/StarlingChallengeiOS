//
//  StatusType.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 31/12/2025.
//

import Foundation

public enum StatusType: Int, CaseIterable {
        case UPCOMING
        case UPCOMING_CANCELLED
        case PENDING
        case REVERSED
        case SETTLED
        case DECLINED
        case REFUNDED
        case RETRYING
        case ACCOUNT_CHECK
}
