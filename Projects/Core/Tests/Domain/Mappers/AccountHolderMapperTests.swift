//
//  AccountHolderMapperTests.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 24/12/2025.
//

import XCTest
import RealmSwift
@testable import Core

final class AccountHolderMapperTests: XCTestCase {
// MARK: Setup and Teardown
    
    private var dateFormatter: DateFormatter!
    
    override func setUp() {
        dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd"
    }
    
// MARK: - Tests
    
    // DTO to Domain
    
        // Valid Params
    
    func test_DTOtoDomain_givenValidParams_whenSuccessfullyMapping_thenReturnsExpectedDomainObject() throws {
        // Setup
        let accountHolderDto = AccountHolderDto(
            accountHolderUid: UUID().uuidString,
            accountHolderType: AccountHolderType.individual.toString().uppercased(),
        )
        
        let individualDto = IndividualDto(
            title: "Mr",
            firstName: "Joe",
            lastName: "Bloggs",
            dateOfBirth: "1980-01-01",
            email: "joe.bloggs@example.com",
            phone: "07900000001",
        )
        
        let expected = AccountHolder(
            uuid: UUID(uuidString: accountHolderDto.accountHolderUid)!,
            title: individualDto.title,
            firstName: individualDto.firstName,
            lastName: individualDto.lastName,
            dateOfBirth: dateFormatter.date(from: "1980-01-01")!,
            email: individualDto.email,
            phone: individualDto.phone,
            accountType: AccountHolderType.individual,
        )
        
        // When
        let actual: AccountHolder = try AccountHolderMapper.toDomain(
            accountHolderDto: accountHolderDto,
            individualDto: individualDto,
        )
        
        XCTAssertEqual(actual.uuid, expected.uuid)
        XCTAssertEqual(actual.title, expected.title)
        XCTAssertEqual(actual.firstName, expected.firstName)
        XCTAssertEqual(actual.lastName, expected.lastName)
        XCTAssertEqual(actual.dateOfBirth, expected.dateOfBirth)
        XCTAssertEqual(actual.email, expected.email)
        XCTAssertEqual(actual.phone, expected.phone)
        XCTAssertEqual(actual.accountType, expected.accountType)
    }
    
        // Date of Birth
    
//    func test_DTOtoDomain_givenNilDateOfBirthField_whenMappingToDomain_thenInvalidDateFormatMappingErrorThrown() throws {
//        // Setup
//        let accountHolderDto = AccountHolderDto(
//            accountHolderUid: UUID().uuidString,
//            accountHolderType: AccountHolderType.individual.toString().uppercased(),
//        )
//        
//        let individualDto = IndividualDto(
//            title: "Mr",
//            firstName: "Joe",
//            lastName: "Bloggs",
//            dateOfBirth: nil,
//            email: "joe.bloggs@example.com",
//            phone: "07900000001",
//        )
//        
//        let expected = MappingErrors.invalidDateFormat
//        
//        // When, Then and Verify
//        XCTAssertThrowsError(try AccountHolderMapper.toDomain(accountHolderDto: accountHolderDto, individualDto: individualDto)) { actual in
//            XCTAssertEqual(actual as? MappingErrors, expected)
//        }
//    }
    
    func test_DTOtoDomain_givenMalformedDateOfBirthField_whenMappingToDomain_thenInvalidDateFormatMappingErrorThrown() throws {
        // Setup
        let accountHolderDto = AccountHolderDto(
            accountHolderUid: UUID().uuidString,
            accountHolderType: AccountHolderType.individual.toString().uppercased(),
        )
        
        let individualDto = IndividualDto(
            title: "Mr",
            firstName: "Joe",
            lastName: "Bloggs",
            dateOfBirth: "01-01-1980",
            email: "joe.bloggs@example.com",
            phone: "07900000001",
        )
        
        let expected = MappingErrors.invalidDateFormat
        
        // When, Then and Verify
        XCTAssertThrowsError(try AccountHolderMapper.toDomain(accountHolderDto: accountHolderDto, individualDto: individualDto)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    func test_DTOtoDomain_givenEmptyDateOfBirthField_whenMappingToDomain_thenInvalidDateFormatMappingErrorThrown() throws {
        // Setup
        let accountHolderDto = AccountHolderDto(
            accountHolderUid: UUID().uuidString,
            accountHolderType: AccountHolderType.individual.toString().uppercased(),
        )
        
        let individualDto = IndividualDto(
            title: "Mr",
            firstName: "Joe",
            lastName: "Bloggs",
            dateOfBirth: "",
            email: "joe.bloggs@example.com",
            phone: "07900000001",
        )
        
        let expected = MappingErrors.invalidDateFormat
        
        // When, Then and Verify
        XCTAssertThrowsError(try AccountHolderMapper.toDomain(accountHolderDto: accountHolderDto, individualDto: individualDto)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
        // UUID
    
//    func test_DTOtoDomain_givenNilUUIDField_whenMappingToDomain_thenInvalidDateFormatMappingErrorThrown() throws {
//        // Setup
//        let accountHolderDto = AccountHolderDto(
//            accountHolderUid: nil,
//            accountHolderType: AccountHolderType.individual.toString().uppercased(),
//        )
//        
//        let individualDto = IndividualDto(
//            title: "Mr",
//            firstName: "Joe",
//            lastName: "Bloggs",
//            dateOfBirth: "1980-01-01",
//            email: "joe.bloggs@example.com",
//            phone: "07900000001",
//        )
//        
//        let expected = MappingErrors.invalidUUIDFormat
//        
//        // When, Then and Verify
//        XCTAssertThrowsError(try AccountHolderMapper.toDomain(accountHolderDto: accountHolderDto, individualDto: individualDto)) { actual in
//            XCTAssertEqual(actual as? MappingErrors, expected)
//        }
//    }
    
    func test_DTOtoDomain_givenMalformedUUIDField_whenMappingToDomain_thenInvalidDateFormatMappingErrorThrown() throws {
        // Setup
        let accountHolderDto = AccountHolderDto(
            accountHolderUid: "UUID-9345668-121212-403359835",
            accountHolderType: AccountHolderType.individual.toString().uppercased(),
        )
        
        let individualDto = IndividualDto(
            title: "Mr",
            firstName: "Joe",
            lastName: "Bloggs",
            dateOfBirth: "1980-01-01",
            email: "joe.bloggs@example.com",
            phone: "07900000001",
        )
        
        let expected = MappingErrors.invalidUUIDFormat
        
        // When, Then and Verify
        XCTAssertThrowsError(try AccountHolderMapper.toDomain(accountHolderDto: accountHolderDto, individualDto: individualDto)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    func test_DTOtoDomain_givenEmptyUUIDField_whenMappingToDomain_thenInvalidDateFormatMappingErrorThrown() throws {
        // Setup
        let accountHolderDto = AccountHolderDto(
            accountHolderUid: "",
            accountHolderType: AccountHolderType.individual.toString().uppercased(),
        )
        
        let individualDto = IndividualDto(
            title: "Mr",
            firstName: "Joe",
            lastName: "Bloggs",
            dateOfBirth: "1980-01-01",
            email: "joe.bloggs@example.com",
            phone: "07900000001",
        )
        
        let expected = MappingErrors.invalidUUIDFormat
        
        // When, Then and Verify
        XCTAssertThrowsError(try AccountHolderMapper.toDomain(accountHolderDto: accountHolderDto, individualDto: individualDto)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
        // Account Type
    
//    func test_DTOtoDomain_givenNilAccountTypeField_whenMappingToDomain_thenInvalidDateFormatMappingErrorThrown() throws {
//        // Setup
//        let accountHolderDto = AccountHolderDto(
//            accountHolderUid: UUID().uuidString,
//            accountHolderType: nil,
//        )
//        
//        let individualDto = IndividualDto(
//            title: "Mr",
//            firstName: "Joe",
//            lastName: "Bloggs",
//            dateOfBirth: "1980-01-01",
//            email: "joe.bloggs@example.com",
//            phone: "07900000001",
//        )
//        
//        let expected = MappingErrors.invalidEnumType
//        
//        // When, Then and Verify
//        XCTAssertThrowsError(try AccountHolderMapper.toDomain(accountHolderDto: accountHolderDto, individualDto: individualDto)) { actual in
//            XCTAssertEqual(actual as? MappingErrors, expected)
//        }
//    }
    
    func test_DTOtoDomain_givenMalformedAccountTypeField_whenMappingToDomain_thenInvalidDateFormatMappingErrorThrown() throws {
        // Setup
        let accountHolderDto = AccountHolderDto(
            accountHolderUid: UUID().uuidString,
            accountHolderType: "INDIVDUAL",
        )
        
        let individualDto = IndividualDto(
            title: "Mr",
            firstName: "Joe",
            lastName: "Bloggs",
            dateOfBirth: "1980-01-01",
            email: "joe.bloggs@example.com",
            phone: "07900000001",
        )
        
        let expected = MappingErrors.invalidEnumType
        
        // When, Then and Verify
        XCTAssertThrowsError(try AccountHolderMapper.toDomain(accountHolderDto: accountHolderDto, individualDto: individualDto)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    func test_DTOtoDomain_givenEmptyAccountTypeField_whenMappingToDomain_thenInvalidDateFormatMappingErrorThrown() throws {
        // Setup
        let accountHolderDto = AccountHolderDto(
            accountHolderUid: UUID().uuidString,
            accountHolderType: "",
        )
        
        let individualDto = IndividualDto(
            title: "Mr",
            firstName: "Joe",
            lastName: "Bloggs",
            dateOfBirth: "1980-01-01",
            email: "joe.bloggs@example.com",
            phone: "07900000001",
        )
        
        let expected = MappingErrors.invalidEnumType
        
        // When, Then and Verify
        XCTAssertThrowsError(try AccountHolderMapper.toDomain(accountHolderDto: accountHolderDto, individualDto: individualDto)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
        // Title
    
//    func test_DTOtoDomain_givenNilTitleField_whenMappingToDomain_thenInvalidDateFormatMappingErrorThrown() throws {
//        // Setup
//        let accountHolderDto = AccountHolderDto(
//            accountHolderUid: UUID().uuidString,
//            accountHolderType: AccountHolderType.individual.toString().uppercased(),
//        )
//        
//        let individualDto = IndividualDto(
//            title: nil,
//            firstName: "Joe",
//            lastName: "Bloggs",
//            dateOfBirth: "1980-01-01",
//            email: "joe.bloggs@example.com",
//            phone: "07900000001",
//        )
//        
//        let expected = MappingErrors.stringFieldIsNilOrEmpty
//        
//        // When, Then and Verify
//        XCTAssertThrowsError(try AccountHolderMapper.toDomain(accountHolderDto: accountHolderDto, individualDto: individualDto)) { actual in
//            XCTAssertEqual(actual as? MappingErrors, expected)
//        }
//    }
    
    func test_DTOtoDomain_givenEmptyTitleField_whenMappingToDomain_thenInvalidDateFormatMappingErrorThrown() throws {
        // Setup
        let accountHolderDto = AccountHolderDto(
            accountHolderUid: UUID().uuidString,
            accountHolderType: AccountHolderType.individual.toString().uppercased(),
        )
        
        let individualDto = IndividualDto(
            title: "",
            firstName: "Joe",
            lastName: "Bloggs",
            dateOfBirth: "1980-01-01",
            email: "joe.bloggs@example.com",
            phone: "07900000001",
        )
        
        let expected = MappingErrors.stringFieldIsNilOrEmpty
        
        // When, Then and Verify
        XCTAssertThrowsError(try AccountHolderMapper.toDomain(accountHolderDto: accountHolderDto, individualDto: individualDto)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
        // First Name

//    func test_DTOtoDomain_givenNilFirstNameField_whenMappingToDomain_thenInvalidDateFormatMappingErrorThrown() throws {
//        // Setup
//        let accountHolderDto = AccountHolderDto(
//            accountHolderUid: UUID().uuidString,
//            accountHolderType: AccountHolderType.individual.toString().uppercased(),
//        )
//        
//        let individualDto = IndividualDto(
//            title: "Mr",
//            firstName: nil,
//            lastName: "Bloggs",
//            dateOfBirth: "1980-01-01",
//            email: "joe.bloggs@example.com",
//            phone: "07900000001",
//        )
//        
//        let expected = MappingErrors.stringFieldIsNilOrEmpty
//        
//        // When, Then and Verify
//        XCTAssertThrowsError(try AccountHolderMapper.toDomain(accountHolderDto: accountHolderDto, individualDto: individualDto)) { actual in
//            XCTAssertEqual(actual as? MappingErrors, expected)
//        }
//    }

    func test_DTOtoDomain_givenEmptyFirstNameField_whenMappingToDomain_thenInvalidDateFormatMappingErrorThrown() throws {
        // Setup
        let accountHolderDto = AccountHolderDto(
            accountHolderUid: UUID().uuidString,
            accountHolderType: AccountHolderType.individual.toString().uppercased(),
        )
        
        let individualDto = IndividualDto(
            title: "Mr",
            firstName: "",
            lastName: "Bloggs",
            dateOfBirth: "1980-01-01",
            email: "joe.bloggs@example.com",
            phone: "07900000001",
        )
        
        let expected = MappingErrors.stringFieldIsNilOrEmpty
        
        // When, Then and Verify
        XCTAssertThrowsError(try AccountHolderMapper.toDomain(accountHolderDto: accountHolderDto, individualDto: individualDto)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
        // Last Name

//    func test_DTOtoDomain_givenNilLastNameField_whenMappingToDomain_thenInvalidDateFormatMappingErrorThrown() throws {
//        // Setup
//        let accountHolderDto = AccountHolderDto(
//            accountHolderUid: UUID().uuidString,
//            accountHolderType: AccountHolderType.individual.toString().uppercased(),
//        )
//        
//        let individualDto = IndividualDto(
//            title: "Mr",
//            firstName: "Joe",
//            lastName: nil,
//            dateOfBirth: "1980-01-01",
//            email: "joe.bloggs@example.com",
//            phone: "07900000001",
//        )
//        
//        let expected = MappingErrors.stringFieldIsNilOrEmpty
//        
//        // When, Then and Verify
//        XCTAssertThrowsError(try AccountHolderMapper.toDomain(accountHolderDto: accountHolderDto, individualDto: individualDto)) { actual in
//            XCTAssertEqual(actual as? MappingErrors, expected)
//        }
//    }

    func test_DTOtoDomain_givenEmptyLastNameField_whenMappingToDomain_thenInvalidDateFormatMappingErrorThrown() throws {
        // Setup
        let accountHolderDto = AccountHolderDto(
            accountHolderUid: UUID().uuidString,
            accountHolderType: AccountHolderType.individual.toString().uppercased(),
        )
        
        let individualDto = IndividualDto(
            title: "Mr",
            firstName: "Joe",
            lastName: "",
            dateOfBirth: "1980-01-01",
            email: "joe.bloggs@example.com",
            phone: "07900000001",
        )
        
        let expected = MappingErrors.stringFieldIsNilOrEmpty
        
        // When, Then and Verify
        XCTAssertThrowsError(try AccountHolderMapper.toDomain(accountHolderDto: accountHolderDto, individualDto: individualDto)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
        // Email

//    func test_DTOtoDomain_givenNilEmailField_whenMappingToDomain_thenInvalidDateFormatMappingErrorThrown() throws {
//        // Setup
//        let accountHolderDto = AccountHolderDto(
//            accountHolderUid: UUID().uuidString,
//            accountHolderType: AccountHolderType.individual.toString().uppercased(),
//        )
//        
//        let individualDto = IndividualDto(
//            title: "Mr",
//            firstName: "Joe",
//            lastName: "Bloggs",
//            dateOfBirth: "1980-01-01",
//            email: nil,
//            phone: "07900000001",
//        )
//        
//        let expected = MappingErrors.stringFieldIsNilOrEmpty
//        
//        // When, Then and Verify
//        XCTAssertThrowsError(try AccountHolderMapper.toDomain(accountHolderDto: accountHolderDto, individualDto: individualDto)) { actual in
//            XCTAssertEqual(actual as? MappingErrors, expected)
//        }
//    }

    func test_DTOtoDomain_givenEmptyEmailField_whenMappingToDomain_thenInvalidDateFormatMappingErrorThrown() throws {
        // Setup
        let accountHolderDto = AccountHolderDto(
            accountHolderUid: UUID().uuidString,
            accountHolderType: AccountHolderType.individual.toString().uppercased(),
        )
        
        let individualDto = IndividualDto(
            title: "Mr",
            firstName: "Joe",
            lastName: "Bloggs",
            dateOfBirth: "1980-01-01",
            email: "",
            phone: "07900000001",
        )
        
        let expected = MappingErrors.stringFieldIsNilOrEmpty
        
        // When, Then and Verify
        XCTAssertThrowsError(try AccountHolderMapper.toDomain(accountHolderDto: accountHolderDto, individualDto: individualDto)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
        // Title

//    func test_DTOtoDomain_givenNilPhoneField_whenMappingToDomain_thenInvalidDateFormatMappingErrorThrown() throws {
//        // Setup
//        let accountHolderDto = AccountHolderDto(
//            accountHolderUid: UUID().uuidString,
//            accountHolderType: AccountHolderType.individual.toString().uppercased(),
//        )
//        
//        let individualDto = IndividualDto(
//            title: "Mr",
//            firstName: "Joe",
//            lastName: "Bloggs",
//            dateOfBirth: "1980-01-01",
//            email: "joe.bloggs@example.com",
//            phone: nil,
//        )
//        
//        let expected = MappingErrors.stringFieldIsNilOrEmpty
//        
//        // When, Then and Verify
//        XCTAssertThrowsError(try AccountHolderMapper.toDomain(accountHolderDto: accountHolderDto, individualDto: individualDto)) { actual in
//            XCTAssertEqual(actual as? MappingErrors, expected)
//        }
//    }

    func test_DTOtoDomain_givenEmptyPhoneField_whenMappingToDomain_thenInvalidDateFormatMappingErrorThrown() throws {
        // Setup
        let accountHolderDto = AccountHolderDto(
            accountHolderUid: UUID().uuidString,
            accountHolderType: AccountHolderType.individual.toString().uppercased(),
        )
        
        let individualDto = IndividualDto(
            title: "Mr",
            firstName: "Joe",
            lastName: "Bloggs",
            dateOfBirth: "1980-01-01",
            email: "joe.bloggs@example.com",
            phone: "",
        )
        
        let expected = MappingErrors.stringFieldIsNilOrEmpty
        
        // When, Then and Verify
        XCTAssertThrowsError(try AccountHolderMapper.toDomain(accountHolderDto: accountHolderDto, individualDto: individualDto)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    // Persistence Store Object to Domain Object
    
        // Valid Params
    
    func test_PersistenceStoreToDomain_givenValidParams_whenSuccessfullyMapping_thenReturnsExpectedDomainObject() throws {
        // Setup
        let pso = RealmAccountHolder(
            uuid: UUID(),
            title: "Mr",
            firstName: "Joe",
            lastName: "Bloggs",
            dateOfBirth: dateFormatter.date(from: "1980-01-01")!,
            email: "joe.bloggs@example.com",
            phone: "07900000001",
            accountType: AccountHolderType.individual.rawValue,
            accounts: List<RealmAccount>() // TODO: Remove
        )
        
        let expected = AccountHolder(
            uuid: pso.uuid,
            title: pso.title,
            firstName: pso.firstName,
            lastName: pso.lastName,
            dateOfBirth: pso.dateOfBirth,
            email: pso.email,
            phone: pso.phone,
            accountType: AccountHolderType.individual,
        )
        
        // When
        let actual: AccountHolder = try AccountHolderMapper.toDomain(object: pso)
        
        XCTAssertEqual(actual.uuid, expected.uuid)
        XCTAssertEqual(actual.title, expected.title)
        XCTAssertEqual(actual.firstName, expected.firstName)
        XCTAssertEqual(actual.lastName, expected.lastName)
        XCTAssertEqual(actual.dateOfBirth, expected.dateOfBirth)
        XCTAssertEqual(actual.email, expected.email)
        XCTAssertEqual(actual.phone, expected.phone)
        XCTAssertEqual(actual.accountType, expected.accountType)
    }
    
        // Account Type

    func test_PersistenceStoreToDomain_givenNegativeAccountType_whenSuccessfullyMapping_thenReturnsExpectedDomainObject() throws {
        // Setup
        let pso = RealmAccountHolder(
            uuid: UUID(),
            title: "Mr",
            firstName: "Joe",
            lastName: "Bloggs",
            dateOfBirth: dateFormatter.date(from: "1980-01-01")!,
            email: "joe.bloggs@example.com",
            phone: "07900000001",
            accountType: -1,
            accounts: List<RealmAccount>() // TODO: Remove
        )
        
        let expected = MappingErrors.invalidEnumType
        
        // When, Then and Verify
        XCTAssertThrowsError(try AccountHolderMapper.toDomain(object: pso)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }

    func test_PersistenceStoreToDomain_givenOutOfBoundsAccountType_whenSuccessfullyMapping_thenReturnsExpectedDomainObject() throws {
        // Setup
        let pso = RealmAccountHolder(
            uuid: UUID(),
            title: "Mr",
            firstName: "Joe",
            lastName: "Bloggs",
            dateOfBirth: dateFormatter.date(from: "1980-01-01")!,
            email: "joe.bloggs@example.com",
            phone: "07900000001",
            accountType: AccountHolderType.allCases.count + 5,
            accounts: List<RealmAccount>() // TODO: Remove
        )
        
        let expected = MappingErrors.invalidEnumType
        
        // When, Then and Verify
        XCTAssertThrowsError(try AccountHolderMapper.toDomain(object: pso)) { actual in
            XCTAssertEqual(actual as? MappingErrors, expected)
        }
    }
    
    // Domain to Persistence Store Object
    
    func test_domainToPersistenceStore_givenValidData_whenSuccessfullyMapping_thenReturnsExpectedObject() {
        // Setup
        let domain = AccountHolder(
            uuid: UUID(),
            title: "Mr",
            firstName: "Joe",
            lastName: "Bloggs",
            dateOfBirth: dateFormatter.date(from: "1980-01-01")!,
            email: "joe.bloggs@example.com",
            phone: "07900000001",
            accountType: AccountHolderType.individual,
        )
        
        let expected = RealmAccountHolder(
            uuid: domain.uuid,
            title: domain.title,
            firstName: domain.firstName,
            lastName: domain.lastName,
            dateOfBirth: domain.dateOfBirth,
            email: domain.email,
            phone: domain.phone,
            accountType: domain.accountType.rawValue,
            accounts: List<RealmAccount>() // TODO: Remove
        )
        
        // When
        let actual = AccountHolderMapper.toPersistence(object: domain)
        
        print("Domain UUID: \(domain.uuid)")
        print("Expected UUID: \(expected.uuid)")
        print("Actual UUID: \(actual.uuid)")
        
        XCTAssertEqual(actual.uuid, expected.uuid)
        XCTAssertEqual(actual.title, expected.title)
        XCTAssertEqual(actual.firstName, expected.firstName)
        XCTAssertEqual(actual.lastName, expected.lastName)
        XCTAssertEqual(actual.dateOfBirth, expected.dateOfBirth)
        XCTAssertEqual(actual.email, expected.email)
        XCTAssertEqual(actual.phone, expected.phone)
        XCTAssertEqual(actual.accountType, expected.accountType)
    }
}
