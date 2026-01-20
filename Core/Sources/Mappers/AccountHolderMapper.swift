//
//  AccountHolderMapper.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 24/12/2025.
//

import Foundation
import OSLog
import RealmSwift

/// Mapping utility responsible for transforming raw DTO's and `PersistenceStore` objects into our `AccountHolder` domain object.
public struct AccountHolderMapper {
    private static let dateFormatter: DateFormatter = DateFormatter()

    /// Transforms API DTO's into a Domain `AccountHolder` object.
    ///
    /// - Parameters:
    ///   - accountHolderDto: The top-level account data from the API
    ///   - individualDto: The personal details of the account holder associated with this account.
    /// - Throws: `MappingErrors` if mandatory fields like UUID, Date, or AccountType are malformed.
    /// - Returns: A validated `AccountHolder` domain model.
    ///
    /// - Note: Date of birth is expected to be in the format of "yyyy-MM-dd".
    public static func toDomain(
        accountHolderDto: AccountHolderDto,
        individualDto: IndividualDto,
        accountDto: AccountDto,
        feedResponseDto: FeedResponseDto,
        balanceDto: BalanceDto,
        savingsGoalDto: SavingsGoalDto?,
    ) throws -> AccountHolder {
        // Attempt to format the date of birth string into a valid date.
        dateFormatter.dateFormat = "yyyy-MM-dd"
        guard let dob = dateFormatter.date(from: individualDto.dateOfBirth) else {
            Logger.statistics.error("Failed to format date of birth: \(individualDto.dateOfBirth)")
            throw MappingErrors.invalidDateFormat
        }
        
        // Attempt to format the UUID string into a valid UUID object.
        guard let uuid = UUID(uuidString: accountHolderDto.accountHolderUid) else {
            Logger.statistics.error("Failed to format 'accountHolderUid' field into valid UUID: Provided: \(accountHolderDto.accountHolderUid)")
            throw MappingErrors.invalidUUIDFormat
        }
        
        // Attempt to convert the account type string into a valid AccountHolderType.
        guard let accountType = AccountHolderType.from(string: accountHolderDto.accountHolderType) else {
            Logger.statistics.error("Failed to convert Account Type: \(accountHolderDto.accountHolderType)")
            throw MappingErrors.invalidEnumType
        }
        
        guard let balance = try? BalanceMapper.toDomain(from: balanceDto) else {
            Logger.statistics.error("Failed to convert Balance: \(balanceDto)")
            throw MappingErrors.invalidEmbeddedObject
        }
        
        // Attempt to convert the account dto into an account array
        guard let account = try? AccountMapper.toDomain(
            accountDto: accountDto,
            feedResponseDto: feedResponseDto,
            balanceDto: balanceDto,
            savingsGoalDto: savingsGoalDto,
        ) else {
            Logger.statistics.error("Failed to convert Account: \(accountDto)")
            throw MappingErrors.invalidEmbeddedObject
        }
        
        // Attempt to ascertain if the string fields are nil or empty
        if individualDto.title.isEmpty {
            Logger.statistics.error("Title is either nil or empty")
            throw MappingErrors.stringFieldIsNilOrEmpty
        }
        if individualDto.firstName.isEmpty {
            Logger.statistics.error("First Name is either nil or empty")
            throw MappingErrors.stringFieldIsNilOrEmpty
        }
        if individualDto.lastName.isEmpty {
            Logger.statistics.error("Last Name is either nil or empty")
            throw MappingErrors.stringFieldIsNilOrEmpty
        }
        if individualDto.email.isEmpty {
            Logger.statistics.error("Email is either nil or empty")
            throw MappingErrors.stringFieldIsNilOrEmpty
        }
        if individualDto.phone.isEmpty {
            Logger.statistics.error("Phone number is either nil or empty")
            throw MappingErrors.stringFieldIsNilOrEmpty
        }
        
        return AccountHolder(
            uuid: uuid,
            title: individualDto.title,
            firstName: individualDto.firstName,
            lastName: individualDto.lastName,
            dateOfBirth: dob,
            email: individualDto.email,
            phone: individualDto.phone,
            accountType: accountType,
            account: account
        )
    }
    
    /// Transforms the `PersistenceStore` object into a Domain `AccountHolder` object.
    ///
    /// - Parameter object: The `PersistenceStore` object to be converted.
    /// - Throws: `MappingErrors` if  AccountType is malformed.
    /// - Returns: A validated `AccountHolder` domain model.
    public static func toDomain(object: RealmAccountHolder) throws -> AccountHolder {
        guard let accountType = AccountHolderType(rawValue: object.accountType) else { throw MappingErrors.invalidEnumType }

        let account: Account = try {
            if let poAccount = object.account {
                do {
                    return try AccountMapper.toDomain(from: poAccount)
                } catch let error {
                    throw error
                }
            } else {
                throw MappingErrors.invalidEmbeddedObject
            }
        }()
        
        return AccountHolder(
            uuid: object.uuid,
            title: object.title,
            firstName: object.firstName,
            lastName: object.lastName,
            dateOfBirth: object.dateOfBirth,
            email: object.email,
            phone: object.phone,
            accountType: accountType,
            account: account
        )
    }
    
    /// Transforms the `AccountHolder` domain object into a `PersistenceStore` object.
    ///
    /// - Parameter object: The domain  object to be converted.
    /// - Returns: A validated `PersistenceStore` object model.
    public static func toPersistence(object: AccountHolder) throws -> RealmAccountHolder {
        return RealmAccountHolder(
            uuid: object.uuid,
            title: object.title,
            firstName: object.firstName,
            lastName: object.lastName,
            dateOfBirth: object.dateOfBirth,
            email: object.email,
            phone: object.phone,
            accountType: object.accountType.rawValue,
            account: try AccountMapper.toPersistence(from: object.account)
        )
    }
}
