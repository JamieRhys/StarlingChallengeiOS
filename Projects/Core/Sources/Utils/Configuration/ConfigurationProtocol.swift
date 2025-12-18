//
//  ConfigurationProtocol.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 17/12/2025.
//

import Foundation

/// A protocol for retrieving configuration values from Info.plist, enabling dependency injection and testing
// cuckoo: generate
public protocol ConfigurationProtocol {
    func value<T>(for key: String) throws -> T where T: LosslessStringConvertible
}
