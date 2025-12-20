//
//  SessionProtocol.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 20/12/2025.
//

import Alamofire

/// An abstraction over `Alamofire`'s implementation of `Session` that allows network requests
/// to be used in unit testing.
public protocol SessionProtocol {
    func request(
        _ convertible: URLConvertible,
        method: HTTPMethod,
        headers: HTTPHeaders?,
    ) -> DataRequestProtocol
}

/// Ensures that `Alamofire`'s `Session` conforms to `SessionProtocol` which
/// allowing it to be injected wherever a `SessionProtocol` is needed.
extension Session: SessionProtocol {
    public func request(
        _ convertible:
        any Alamofire.URLConvertible,
        method: Alamofire.HTTPMethod,
        headers: Alamofire.HTTPHeaders?) -> DataRequestProtocol {
            self.request(
                convertible,
                method: method,
                parameters: nil,
                encoding: URLEncoding.default,
                headers: headers,
            )
    }
}
