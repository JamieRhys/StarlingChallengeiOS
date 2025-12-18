//
//  Configuration.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 16/12/2025.
//

import Foundation

/// A utility for retrieving type-safe configuration values from the app's Info.plist.
///
/// Use this enum to access values stored in the app's Info.plist file with compile-time
/// type safety and proper error handling.
///
/// ## Usage Example
///
/// Given an Info.plist with:
/// ```xml
/// <key>API_BASE_URL</key>
/// <string>https://api.example.com</string>
///
/// <key>API_TIMEOUT</key>
/// <integer>30</integer>
/// ```
///
/// You can retrieve values like:
/// ```swift
/// do {
///     let baseURL: String = try Configuration.value(for: "API_BASE_URL")
///     let timeout: Int = try Configuration.value(for: "API_TIMEOUT")
/// } catch {
///     print("Configuration error: \(error)")
/// }
/// ```
///
enum Configuration {
    
    /// Errors that can occur when retrieving configuration values.
    enum Error: Swift.Error {
        /// The requested key does not exist in Info.plist
        case missingKey
        
        /// The value exists but cannot be converted to the requested type
        case invalidValue
    }
    
    /// Retrieves a type-safe value from the app's Info.plist.
    ///
    /// This method looks up a value in the main bundle's Info.plist and attempts to convert it to the requested
    /// type. The type must conform to `LosslessStringConvertible`, which includes common types like
    /// `String`, `Int`, `Double`, `Bool` and `URL`.
    ///
    /// - Parameter key: The key to look up in Info,plist
    /// - Returns: The value associated with the key, convert to type `T`.
    /// - Throws: `Configuration.Error.missingKey` if the key doesn't exist in Info.plist
    ///           `Configuration.Error.invalidValue` if the value cannot be converted to type `T`
    ///
    /// ## Type Conversion
    ///
    /// The method handles two scenarios:
    /// 1. The value is already the correct type (e.g. a number in Info.plist when requesting `Int`)
    /// 2. The value is a `String` that can be converted to the requested type (e.g. "123" -> 123
    ///
    /// ## Example
    /// ```swift
    /// // Retrieve a String value
    /// let apiKey: String = try Configuration.value(for: "API_KEY")
    ///
    /// // Retrieve an Int value
    /// let maxRetries: Int = try Configuration.value(for: "MAX_RETRIES")
    ///
    /// // Retrieve a Bool value
    /// let debugEnabled: Bool = try Configuration.value(for: "DEBUG_MODE")
    /// ```
    ///
    /// ## Error Handling
    /// ```swift
    /// do {
    ///     let timeout: Int = try Configuration.value(for: "TIMEOUT")
    /// } catch Configuration.Error.missingKey {
    ///     print("TIMEOUT key not found in Info.plist")
    /// } catch Configuration.Error.invalidValue {
    ///     print("TIMEOUT value cannot be converted to Int")
    /// } catch {
    ///     print("Unexpected error: \(error)")
    /// }
    /// ```
    static func value<T>(for key: String) throws -> T where T: LosslessStringConvertible {
        try value(for: key, in: Bundle.main)
    }
    
    static func value<T>(for key: String, in bundle: BundleTypeProtocol) throws -> T where T: LosslessStringConvertible {
        // Attempt to retrieve value from Info.plist
        guard let object = bundle.object(forInfoDictionaryKey: key) else {
            throw Error.missingKey
        }
        
        switch object {
            case let value as T:
                // Value is already the correct type
                return value
            case let string as String:
                // Value is a String type. Attempt to convert it to the requested type.
                guard let value = T(string) else { fallthrough }
                return value
            default:
                // Cannot convert the value to the requested type.
                throw Error.invalidValue
        }
    }
}

extension Configuration: ConfigurationProtocol {
    func value<T>(for key: String) throws -> T where T: LosslessStringConvertible {
        try Configuration.value(for: key)
    }
}
