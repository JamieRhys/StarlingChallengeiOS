//
//  NetworkClientProtocol.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 18/12/2025.
//

import Alamofire
import Foundation

/// Abstraction for performing HTTP network requests.
///
/// `NetworkClientProtocol` defines a generic interface for executing
/// network requests and decoding responses into strongly typed models.
/// It's intended to be implemented by the concrete networking layers and
/// mocked in unit tests.
public protocol NetworkClientProtocol {
    
    /// Executes the HTTP request and decodes the response into the specified type on success,
    /// or decode the failure into a usable error.
    ///
    /// The request is performed asynchronously.
    ///
    /// - Parameters:
    ///     - url: The endpoint URL for the request
    ///     - headers: Optional HTTP headers to include within the request.
    ///     - method: The HTTP method to be used (e.g. POST and GET).
    ///     - type: The expected response type to be decoded.
    ///     - completion: The Completion Handler called with either decoded response or
    ///     an error if the request or decoding fails.
    func request<T: Codable>(
        url: URL,
        headers: HTTPHeaders?,
        method: HTTPMethod,
        type: T.Type,
        completion: @escaping (Result<T, ApiErrors>) -> Void,
    )
}
