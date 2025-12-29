//
//  CaseIterable+Extensions.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 24/12/2025.
//

import Foundation

public extension CaseIterable {
    static func from(string: String) -> Self? { Self.allCases.first { string.lowercased() == "\($0)" } }
    func toString() -> String { return "\(self)" }
}
