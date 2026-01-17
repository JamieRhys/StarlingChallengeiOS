//
//  SourceType.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 31/12/2025.
//

import Foundation

public enum SourceType: Int, CaseIterable {
        case BRITISH_BUSINESS_BANK_FEES
        case CARD_FEE_CHARGE
        case CASH_DEPOSIT
        case CASH_DEPOSIT_CHARGE
        case CASH_WITHDRAWAL
        case CASH_WITHDRAWAL_CHARGE
        case CHAPS
        case CHEQUE
        case CICS_CHEQUE
        case CURRENCY_CLOUD
        case DIRECT_CREDIT
        case DIRECT_DEBIT
        case DIRECT_DEBIT_DISPUTE
        case INTERNAL_TRANSFER
        case MASTER_CARD
        case MASTERCARD_MONEYSEND
        case MASTERCARD_CHARGEBACK
        case MISSED_PAYMENT_FEE
        case FASTER_PAYMENTS_IN
        case FASTER_PAYMENTS_OUT
        case FASTER_PAYMENTS_REVERSAL
        case STRIPE_FUNDING
        case INTEREST_PAYMENT
        case NOSTRO_DEPOSIT
        case OVERDRAFT
        case OVERDRAFT_INTEREST_WAIVED
        case FASTER_PAYMENTS_REFUND
        case STARLING_PAY_STRIPE
        case ON_US_PAY_ME
        case LOAN_PRINCIPAL_PAYMENT
        case LOAN_REPAYMENT
        case LOAN_OVERPAYMENT
        case LOAN_LATE_PAYMENT
        case LOAN_FEE_PAYMENT
        case LOAN_INTEREST_CHARGE
        case SEPA_CREDIT_TRANSFER
        case SEPA_DIRECT_DEBIT
        case TARGET2_CUSTOMER_PAYMENT
        case FX_TRANSFER
        case ISS_PAYMENT
        case STARLING_PAYMENT
        case SUBSCRIPTION_CHARGE
        case OVERDRAFT_FEE
        case WITHHELD_TAX
        case ERRORS_AND_OMISSION
        case INTEREST_V2_PAYMENT
}
