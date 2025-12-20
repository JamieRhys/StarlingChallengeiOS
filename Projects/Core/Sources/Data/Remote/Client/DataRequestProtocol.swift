//
//  DataRequestProtocol.swift
//  CoreTests
//
//  Created by Jamie-Rhys Edwards on 20/12/2025.
//

import Alamofire
import Foundation

public protocol DataRequestProtocol {
    @discardableResult
    func validate(statusCode: Range<Int>) -> Self
    
    @discardableResult
    func responseDecodable<T: Decodable>(
        of type: T.Type,
        completionHandler: @escaping (AFDataResponse<T>) -> Void
    ) -> Self
}

extension DataRequest: DataRequestProtocol {
    public func responseDecodable<T: Decodable>(
        of type: T.Type,
        completionHandler: @escaping (AFDataResponse<T>) -> Void
    ) -> Self {
        return self.responseDecodable(
            of: type,
            queue: .main,
            dataPreprocessor: DataResponseSerializer.defaultDataPreprocessor,
            decoder: JSONDecoder(),
            emptyResponseCodes: DataResponseSerializer.defaultEmptyResponseCodes,
            emptyRequestMethods: DataResponseSerializer.defaultEmptyRequestMethods,
            completionHandler: completionHandler
        )
    }
}
