//
//  AFDataResponseHelper.swift
//  Core
//
//  Created by Jamie-Rhys Edwards on 20/12/2025.
//

import Foundation
import Alamofire

enum AFDataResponseHelper {
    static func success<T: Codable>(_ value: T) -> AFDataResponse<T> {
        let data = try? JSONEncoder().encode(value)
        return AFDataResponse<T>(
            request: nil,
            response: HTTPURLResponse(
                url: URL(string: "https://test.com")!,
                statusCode: 200,
                httpVersion: nil,
                headerFields: nil
            ),
            data: data,
            metrics: nil,
            serializationDuration: 0,
            result: .success(value)
        )
    }
    
    static func failure<T>(statusCode: Int, error: AFError) -> AFDataResponse<T> {
        return AFDataResponse<T>(
            request: nil,
            response: HTTPURLResponse(
                url: URL(string: "https://test.com")!,
                statusCode: statusCode,
                httpVersion: nil,
                headerFields: nil
            ),
            data: nil,
            metrics: nil,
            serializationDuration: 0,
            result: .failure(error)
        )
    }
    
    static func networkFailure<T>(error: Error) -> AFDataResponse<T> {
        let afError = AFError.sessionTaskFailed(error: error)
        return AFDataResponse<T>(
            request: nil,
            response: nil,
            data: nil,
            metrics: nil,
            serializationDuration: 0,
            result: .failure(afError)
        )
    }
}
