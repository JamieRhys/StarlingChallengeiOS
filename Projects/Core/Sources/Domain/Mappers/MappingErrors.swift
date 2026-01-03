//
//  MappingErrors.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 24/12/2025.
//

import Foundation

/// Provides all expected errors when mapping data from one type to another.
public enum MappingErrors: Error {
    /// `invalidUUIDFormat` occurs when the expected UUID provided by the API is not in a format
    /// we are expecting, or missing entirely.
    case invalidUUIDFormat
    
    /// `invalidDateFormat` occurs when the expected date format is not correct
    /// or missing.
    case invalidDateFormat
    
    /// `invalidEnumType` occurs when the expected enum type is either not correct, out of bounds
    /// or missing entirely.
    case invalidEnumType
    
    /// `stringFieldIsNilOrEmpty` occurs when the expected String field is either empty or nil.
    case stringFieldIsNilOrEmpty
    
    /// `invalidEmbeddedObject` occurs when an embedded object is malformed.
    case invalidEmbeddedObject
}
