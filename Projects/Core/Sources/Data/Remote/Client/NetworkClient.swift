//
//  NetworkClient.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 18/12/2025.
//

import Alamofire
import Foundation

/// The concrete implementation for `NetworkClientProtocol`.
class NetworkClient: NetworkClientProtocol {
    func request<T: Codable>(
        url: URL,
        headers: HTTPHeaders?,
        method: HTTPMethod,
        type: T.Type,
        completion: @escaping (Result<T, Error>) -> Void,
    ) {
        AF.request(
            url,
            method: method,
            headers: headers,
        )
        .responseDecodable(of: type) { response in
            switch response.result {
                case .success(let value):
                    completion(.success(value))
                case .failure(let error):
                    completion(.failure(error))
            }
        }
    }
}
