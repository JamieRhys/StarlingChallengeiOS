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
    
    public func request<T: Codable>(
        url: URL,
        headers: HTTPHeaders?,
        method: HTTPMethod,
        type: T.Type,
        completion: @escaping (Result<T, ApiErrors>) -> Void,
    ) {
        // Build the request.
        session.request(
            url,
            method: method,
            headers: headers,
        )
        // Ensure the response from the request is greater than 200 but less than 300
        .validate(statusCode: 200..<300)
        .responseDecodable(of: type) { response in
            switch response.result {
                case .success(let value):
                    // If the response is successful (between 200 and 300), just return the value
                    completion(.success(value))
                case .failure(let error):
                    // If it's greater than 300 (likely between 400 and 500), check to see if there is
                    // an erronious error first.
                    //
                    // This is likely to be either a connection failure such as the user having no internet
                    // on their device.
                    guard let statusCode = error.responseCode else {
                        completion(.failure(ApiErrors.networkError(error)))
                        return
                    }
                    
                    switch(statusCode) {
                        case 401:
                            // Usually caused by the access token expiring prior to making the
                            // request. A refresh of the token and then a retry is normally the
                            // best course of action here.
                            Logger.statistics.error("Unauthorised error received from API. Check access token is valid.")
                            completion(.failure(ApiErrors.unauthorised))
                        case 403:
                            // Usually caused when trying to access an something that we don't have
                            // access rights to.
                            Logger.statistics.error("Forbidden error received from API. Check access rights to the information being requested.")
                            completion(.failure(ApiErrors.forbidden))
                        case 404:
                            // Usually caused when trying to access something that does not exist on
                            // the server we're making the request to.
                            Logger.statistics.error("Not found error received from API. Check the resource your trying to access exists.")
                            completion(.failure(ApiErrors.notFound))
                        case 429:
                            // Usually caused when we've sent too many requests in a given amount of
                            // time.
                            Logger.statistics.error("Woah there, slow down! You've hit the rate limit.")
                            completion(.failure(ApiErrors.tooManyRequests))
                        case 500:
                            // Usually caused when the server encounters an unexpected issue when trying
                            // to fulfil a request.
                            Logger.statistics.error("The server is having trouble right now. Try again later.")
                            completion(.failure(ApiErrors.internalServerError))
                        default:
                            // If there's an error response outside of what's already planned, just pass it
                            // to the caller.
                            Logger.statistics.error("Unknown status code when making a network request: \(String("\(error.responseCode)"))")
                            completion(.failure(ApiErrors.unknownStatusCode(error.responseCode)))
                    }
            }
        }
    }
}
