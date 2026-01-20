//
//  RepositoryErrors.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 30/12/2025.
//

import Foundation

/// Represents each error type that can occur in a repository within the application.
///
/// This will standardise the way the errors are presented to the `Presentation` layer in
/// a more user friendly manner by providing a `failureReason` as well as a `recoverySuggestion`.
/// These will help the user fix any issues the app may be having.
public enum RepositoryErrors: LocalizedError {
    /// Normally caused when the server is unable to process the request due to it being invalid, corrupt
    /// or malformed.
    case badRequestError
    
    /// Normally caused when the device does not have access to the internet, or the API is unable to make a
    /// request to its server.
    case connectionError
    
    /// Caused when the provided access token to request sensitive data is missing, invalid or incorrect.
    case invalidAccessTokenError
    
    /// Caused when information requested is not provided, invalid or malformed.
    case missingAccountInformationError
    
    /// Caused when attempting to map or parse data from one type to another.
    case parsingError
    
    /// An internal or unknown error has occurred and should be handled accordingly.
    case internalError
    
    /// The description of the error and how it could be fixed.
    public var errorDescription: String? {
        switch self {
            case .badRequestError:
                return "The request was invalid, corrupt or malformed. Please check and try again."
            case .connectionError:
                return "Connection lost. Please check or try again later."
            case .invalidAccessTokenError:
                return "Access token is either missing, expired or malformed. Please check and try again."
            case .missingAccountInformationError:
                return "We were unable to find your account information."
            case .parsingError, .internalError:
                return "Something went wrong. Please try again later."
        }
    }
}
