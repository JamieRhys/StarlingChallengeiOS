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
    func validate(statusCode: Range<Int>) -> DataRequestProtocol
    
    func value<T: Decodable>(of type: T.Type) async throws -> T
}

extension DataRequest: DataRequestProtocol {
    
    @discardableResult
    public func validate(statusCode: Range<Int>) -> DataRequestProtocol {
        return self.validate(statusCode: statusCode) as DataRequest
    }
    
    public func value<T: Decodable>(of type: T.Type) async throws -> T {
        // Now using Alamofire's native async implementation.
        return try await self.serializingDecodable(type).value
    }
}
