//
//  NetworkClient.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 18/12/2025.
//

import Alamofire
import Foundation
import OSLog

/// The concrete implementation for `NetworkClientProtocol`.
public class NetworkClient: NetworkClientProtocol {
    
    private let session: SessionProtocol
    
    public init(session: SessionProtocol = AF) {
        self.session = session
    }
    
    public func request<T: Codable, R: Encodable>(
        url: URL,
        headers: HTTPHeaders?,
        method: HTTPMethod,
        parameters: R? = nil,
        encoder: ParameterEncoder = JSONParameterEncoder.default,
        type: T.Type
    ) async throws -> T {
        do {
            return try await session.request(
                url,
                method: method,
                headers: headers,
                parameters: parameters,
                encoder: encoder,
            )
            .validate(statusCode: 200..<300)
            .value(of: type)
        } catch let error {
            Logger.statistics.error("Api Error Caught: \(error), \(error.localizedDescription)")
            throw mapToApiError(error)
        }
    }
    
// MARK: - Helpers
    
    private func mapToApiError(_ error: Error) -> ApiErrors {
        if let afError = error as? AFError, let code = afError.responseCode {
            switch code {
                case 400:
                    // Usually caused when the server is unable to find a resource due to an
                    // invalid, corrupt or malformed request.
                    // Checking the request is correct is the best course of action here.
                    Logger.statistics.error("Bad request to server. Check request is correct.")
                case 401:
                    // Usually caused by the access token expiring prior to making the
                    // request. A refresh of the token and then a retry is normally the
                    // best course of action here.
                    Logger.statistics.error("Unauthorised error received from API. Check access token is valid.")
                    return ApiErrors.unauthorised
                case 403:
                    // Usually caused when trying to access something that we don't have
                    // access rights to.
                    Logger.statistics.error("Forbidden error received from API. Check access rights to the information being requested.")
                    return ApiErrors.forbidden
                case 404:
                    // Usually caused when trying to access something that does not exist on
                    // the server we're making the request to.
                    Logger.statistics.error("Not found error received from API. Check the resource your trying to access exists.")
                    return ApiErrors.notFound
                case 429:
                    // Usually caused when we've sent too many requests in a given amount of
                    // time.
                    Logger.statistics.error("Woah there, slow down! You've hit the rate limit.")
                    return ApiErrors.tooManyRequests
                case 500:
                    // Usually caused when the server encounters an unexpected issue when trying
                    // to fulfil a request.
                    Logger.statistics.error("The server is having trouble right now. Try again later.")
                    return ApiErrors.internalServerError
                default:
                    // If there's an error response outside of what's already planned, just pass it
                    // to the caller.
                    Logger.statistics.error("Unknown status code when making a network request: \(String("\(code)")) - \(error.localizedDescription)")
                    return ApiErrors.unknownStatusCode(code)
            }
        }
        
        return .networkError(error)
    }
}
