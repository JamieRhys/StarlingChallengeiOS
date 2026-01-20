//
//  ApiErrors.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 19/12/2025.
//

import Foundation

/// A list of expected error status codes from the API at any given time.
///
/// This is used to produce a format better understood by the application.
public enum ApiErrors: Error, Equatable {
    /// Status code 400
    case badRequest
    
    /// Status code 401
    case unauthorised
    
    /// Status code 403
    case forbidden
    
    /// Status code 404
    case notFound
    
    /// Status code 429
    case tooManyRequests
    
    /// Status code 500
    case internalServerError
    
    /// Unknown status code to us
    case unknownStatusCode(Int?)
    
    /// Network error
    case networkError(Error)
    
    case invalidUrl
    
    public static func == (lhs: ApiErrors, rhs: ApiErrors) -> Bool {
        switch (lhs, rhs) {
        case (.badRequest, .badRequest):
            return true
        case (.unauthorised, .unauthorised):
            return true
        case (.forbidden, .forbidden):
            return true
        case (.notFound, .notFound):
            return true
        case (.tooManyRequests, .tooManyRequests):
            return true
        case (.internalServerError, .internalServerError):
            return true
        case (.unknownStatusCode(let lhsCode), .unknownStatusCode(let rhsCode)):
            return lhsCode == rhsCode
        case (.networkError(let lhsError), .networkError(let rhsError)):
            // Compare error types and localized descriptions
            return type(of: lhsError) == type(of: rhsError) &&
                   lhsError.localizedDescription == rhsError.localizedDescription
            case (.invalidUrl, .invalidUrl):
                return true
        default:
            return false
        }
    }
}
