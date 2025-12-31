//
//  SourceSubType.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 31/12/2025.
//

import Foundation

public enum SourceSubType: Int, CaseIterable {
        case CONTACTLESS
        case MAGNETIC_STRIP
        case MANUAL_KEY_ENTRY
        case CHIP_AND_PIN
        case ONLINE
        case ATM
        case CREDIT_AUTH
        case APPLE_PAY
        case APPLE_PAY_ONLINE
        case ANDROID_PAY
        case ANDROID_PAY_ONLINE
        case FITBIT_PAY
        case GARMIN_PAY
        case SAMSUNG_PAY
        case CLICK_TO_PAY
        case OTHER_WALLET
        case CARD_SUBSCRIPTION
        case NOT_APPLICABLE
        case UNKNOWN
        case DEPOSIT
        case OVERDRAFT
        case SETTLE_UP
        case NEARBY
        case TRANSFER_SAME_CURRENCY
        case NEW_CARD
        case NEW_CARD_OVERSEAS
}
