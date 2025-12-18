//
//  BundleTypeProtocol.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 18/12/2025.
//

import Foundation

/// Abstraction over `Bundle` used to access `Info.plist` values.
///
/// This protocol exists to allow `Bundle` to be mocked in unit tests.
/// In production, `Bundle` itself conforms to this protocol, so no additional
/// behaviour is introduced.
///
/// By depending on `BundleTypeProtocol`, instead of `Bundle` directly,
/// configuration lookup logic can be tested without reading from an actual
/// `Info.plist`.
protocol BundleTypeProtocol: AnyObject {
    /// Returns the value of associated with the specified key in the receiver's information property list.
    func object(forInfoDictionaryKey key: String) -> Any?
}

/// Ensures that `Bundle` confirms to the protocol so it can be used interchangeably with mocked
/// implementations in tests.
extension Bundle: BundleTypeProtocol {}
