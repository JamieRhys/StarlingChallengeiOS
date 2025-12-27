//
//  AccountHolderMapper.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 24/12/2025.
//

import Foundation
import OSLog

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
    public static func toDomain(accountHolderDto: AccountHolderDto, individualDto: IndividualDto) throws -> AccountHolder {
        // Attempt to format the date of birth string into a valid date.
        dateFormatter.dateFormat = "yyyy-MM-dd"
        guard let dob = dateFormatter.date(from: individualDto.dateOfBirth ?? "") else {
            Logger.statistics.error("Failed to format date of birth: \(individualDto.dateOfBirth ?? "Not provided")")
            throw MappingErrors.invalidDateFormat
        }
        
        // Attempt to format the UUID string into a valid UUID object.
        guard let uuid = UUID(uuidString: accountHolderDto.accountHolderUid ?? "") else {
            Logger.statistics.error("Failed to format UUID: \(accountHolderDto.accountHolderUid ?? "Not provided")")
            throw MappingErrors.invalidUUIDFormat
        }
        
        // Attempt to convert the account type string into a valid AccountHolderType.
        guard let accountType = AccountHolderType.from(string: accountHolderDto.accountHolderType ?? "") else {
            Logger.statistics.error("Failed to convert Account Type: \(accountHolderDto.accountHolderType ?? "Not provided")")
            throw MappingErrors.invalidEnumType
        }
        
        // Attempt to ascertain if the string fields are nil or empty
        guard let title = individualDto.title, !title.isEmpty else {
            Logger.statistics.error("Title is either nil or empty")
            throw MappingErrors.stringFieldIsNilOrEmpty
        }
        guard let firstName = individualDto.firstName, !firstName.isEmpty else {
            Logger.statistics.error("First Name is either nil or empty")
            throw MappingErrors.stringFieldIsNilOrEmpty
        }
        guard let lastName = individualDto.lastName, !lastName.isEmpty else {
            Logger.statistics.error("Last Name is either nil or empty")
            throw MappingErrors.stringFieldIsNilOrEmpty
        }
        guard let email = individualDto.email, !email.isEmpty else {
            Logger.statistics.error("Email is either nil or empty")
            throw MappingErrors.stringFieldIsNilOrEmpty
        }
        guard let phone = individualDto.phone, !phone.isEmpty else {
            Logger.statistics.error("Phone number is either nil or empty")
            throw MappingErrors.stringFieldIsNilOrEmpty
        }
        
        return AccountHolder(
            uuid: uuid,
            title: title,
            firstName: firstName,
            lastName: lastName,
            dateOfBirth: dob,
            email: email,
            phone: phone,
            accountType: accountType
        )
    }
    
    /// Transforms the `PersistenceStore` object into a Domain `AccountHolder` object.
    ///
    /// - Parameter object: The `PersistenceStore` object to be converted.
    /// - Throws: `MappingErrors` if  AccountType is malformed.
    /// - Returns: A validated `AccountHolder` domain model.
    public static func toDomain(object: RealmAccountHolder) throws -> AccountHolder {
        guard let accountType = AccountHolderType(rawValue: object.accountType) else { throw MappingErrors.invalidEnumType }
        
        return AccountHolder(
            uuid: object.uuid,
            title: object.title,
            firstName: object.firstName,
            lastName: object.lastName,
            dateOfBirth: object.dateOfBirth,
            email: object.email,
            phone: object.phone,
            accountType: accountType
        )
    }
    
    /// Transforms the `AccountHolder` domain object into a `PersistenceStore` object.
    ///
    /// - Parameter object: The domain  object to be converted.
    /// - Returns: A validated `PersistenceStore` object model.
    public static func toPersistence(object: AccountHolder) -> RealmAccountHolder {
        return RealmAccountHolder(
            uuid: object.uuid,
            title: object.title,
            firstName: object.firstName,
            lastName: object.lastName,
            dateOfBirth: object.dateOfBirth,
            email: object.email,
            phone: object.phone,
            accountType: object.accountType.rawValue
        )
    }
}
