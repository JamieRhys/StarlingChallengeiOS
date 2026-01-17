// MARK: - Mocks generated from file: 'Sources/Networking/Client/DataRequestProtocol.swift' at 2026-01-17 23:00:52 +0000

import Cuckoo
import Alamofire
import Foundation
@testable import Core

public class MockDataRequestProtocol: DataRequestProtocol, Cuckoo.ProtocolMock, @unchecked Sendable {
    public typealias MocksType = any DataRequestProtocol
    public typealias Stubbing = __StubbingProxy_DataRequestProtocol
    public typealias Verification = __VerificationProxy_DataRequestProtocol

    // Original typealiases

    public let cuckoo_manager = Cuckoo.MockManager.preconfiguredManager ?? Cuckoo.MockManager(hasParent: false)

    private var __defaultImplStub: (any DataRequestProtocol)?

    public func enableDefaultImplementation(_ stub: any DataRequestProtocol) {
        __defaultImplStub = stub
        cuckoo_manager.enableDefaultStubImplementation()
    }


    public func validate(statusCode p0: Range<Int>) -> DataRequestProtocol {
        return cuckoo_manager.call(
            "validate(statusCode p0: Range<Int>) -> DataRequestProtocol",
            parameters: (p0),
            escapingParameters: (p0),
            superclassCall: Cuckoo.MockManager.crashOnProtocolSuperclassCall(),
            defaultCall: __defaultImplStub!.validate(statusCode: p0)
        )
    }

    public func value<T: Decodable> (of p0: T.Type) async throws -> T {
        return try await cuckoo_manager.callThrows(
            "value<T: Decodable> (of p0: T.Type) async throws -> T",
            parameters: (p0),
            escapingParameters: (p0),
            errorType: Swift.Error.self,
            superclassCall: Cuckoo.MockManager.crashOnProtocolSuperclassCall(),
            defaultCall: await __defaultImplStub!.value(of: p0)
        )
    }

    public struct __StubbingProxy_DataRequestProtocol: Cuckoo.StubbingProxy {
        private let cuckoo_manager: Cuckoo.MockManager
    
        public init(manager: Cuckoo.MockManager) {
            self.cuckoo_manager = manager
        }
        
        func validate<M1: Cuckoo.Matchable>(statusCode p0: M1) -> Cuckoo.ProtocolStubFunction<(Range<Int>), DataRequestProtocol> where M1.MatchedType == Range<Int> {
            let matchers: [Cuckoo.ParameterMatcher<(Range<Int>)>] = [wrap(matchable: p0) { $0 }]
            return .init(stub: cuckoo_manager.createStub(for: MockDataRequestProtocol.self,
                method: "validate(statusCode p0: Range<Int>) -> DataRequestProtocol",
                parameterMatchers: matchers
            ))
        }
        
        func value<M1: Cuckoo.Matchable, T: Decodable>(of p0: M1) -> Cuckoo.ProtocolStubThrowingFunction<(T.Type), T,Swift.Error> where M1.MatchedType == T.Type {
            let matchers: [Cuckoo.ParameterMatcher<(T.Type)>] = [wrap(matchable: p0) { $0 }]
            return .init(stub: cuckoo_manager.createStub(for: MockDataRequestProtocol.self,
                method: "value<T: Decodable> (of p0: T.Type) async throws -> T",
                parameterMatchers: matchers
            ))
        }
    }

    public struct __VerificationProxy_DataRequestProtocol: Cuckoo.VerificationProxy {
        private let cuckoo_manager: Cuckoo.MockManager
        private let callMatcher: Cuckoo.CallMatcher
        private let sourceLocation: Cuckoo.SourceLocation
    
        public init(manager: Cuckoo.MockManager, callMatcher: Cuckoo.CallMatcher, sourceLocation: Cuckoo.SourceLocation) {
            self.cuckoo_manager = manager
            self.callMatcher = callMatcher
            self.sourceLocation = sourceLocation
        }
        
        
        @discardableResult
        func validate<M1: Cuckoo.Matchable>(statusCode p0: M1) -> Cuckoo.__DoNotUse<(Range<Int>), DataRequestProtocol> where M1.MatchedType == Range<Int> {
            let matchers: [Cuckoo.ParameterMatcher<(Range<Int>)>] = [wrap(matchable: p0) { $0 }]
            return cuckoo_manager.verify(
                "validate(statusCode p0: Range<Int>) -> DataRequestProtocol",
                callMatcher: callMatcher,
                parameterMatchers: matchers,
                sourceLocation: sourceLocation
            )
        }
        
        
        @discardableResult
        func value<M1: Cuckoo.Matchable, T: Decodable>(of p0: M1) -> Cuckoo.__DoNotUse<(T.Type), T> where M1.MatchedType == T.Type {
            let matchers: [Cuckoo.ParameterMatcher<(T.Type)>] = [wrap(matchable: p0) { $0 }]
            return cuckoo_manager.verify(
                "value<T: Decodable> (of p0: T.Type) async throws -> T",
                callMatcher: callMatcher,
                parameterMatchers: matchers,
                sourceLocation: sourceLocation
            )
        }
    }
}

public class DataRequestProtocolStub:DataRequestProtocol, @unchecked Sendable {


    
    public func validate(statusCode p0: Range<Int>) -> DataRequestProtocol {
        return DefaultValueRegistry.defaultValue(for: (DataRequestProtocol).self)
    }
    
    public func value<T: Decodable> (of p0: T.Type) async throws -> T {
        return DefaultValueRegistry.defaultValue(for: (T).self)
    }
}




// MARK: - Mocks generated from file: 'Sources/Networking/Client/NetworkClientProtocol.swift' at 2026-01-17 23:00:52 +0000

import Cuckoo
import Alamofire
import Foundation
@testable import Core

public class MockNetworkClientProtocol: NetworkClientProtocol, Cuckoo.ProtocolMock, @unchecked Sendable {
    public typealias MocksType = any NetworkClientProtocol
    public typealias Stubbing = __StubbingProxy_NetworkClientProtocol
    public typealias Verification = __VerificationProxy_NetworkClientProtocol

    // Original typealiases

    public let cuckoo_manager = Cuckoo.MockManager.preconfiguredManager ?? Cuckoo.MockManager(hasParent: false)

    private var __defaultImplStub: (any NetworkClientProtocol)?

    public func enableDefaultImplementation(_ stub: any NetworkClientProtocol) {
        __defaultImplStub = stub
        cuckoo_manager.enableDefaultStubImplementation()
    }


    public func request<T: Codable, R: Encodable> (url p0: URL, headers p1: HTTPHeaders?, method p2: HTTPMethod, parameters p3: R?, encoder p4: ParameterEncoder, type p5: T.Type) async throws -> T {
        return try await cuckoo_manager.callThrows(
            "request<T: Codable, R: Encodable> (url p0: URL, headers p1: HTTPHeaders?, method p2: HTTPMethod, parameters p3: R?, encoder p4: ParameterEncoder, type p5: T.Type) async throws -> T",
            parameters: (p0, p1, p2, p3, p4, p5),
            escapingParameters: (p0, p1, p2, p3, p4, p5),
            errorType: Swift.Error.self,
            superclassCall: Cuckoo.MockManager.crashOnProtocolSuperclassCall(),
            defaultCall: await __defaultImplStub!.request(url: p0, headers: p1, method: p2, parameters: p3, encoder: p4, type: p5)
        )
    }

    public struct __StubbingProxy_NetworkClientProtocol: Cuckoo.StubbingProxy {
        private let cuckoo_manager: Cuckoo.MockManager
    
        public init(manager: Cuckoo.MockManager) {
            self.cuckoo_manager = manager
        }
        
        func request<M1: Cuckoo.Matchable, M2: Cuckoo.OptionalMatchable, M3: Cuckoo.Matchable, M4: Cuckoo.OptionalMatchable, M5: Cuckoo.Matchable, M6: Cuckoo.Matchable, T: Codable, R: Encodable>(url p0: M1, headers p1: M2, method p2: M3, parameters p3: M4, encoder p4: M5, type p5: M6) -> Cuckoo.ProtocolStubThrowingFunction<(URL, HTTPHeaders?, HTTPMethod, R?, ParameterEncoder, T.Type), T,Swift.Error> where M1.MatchedType == URL, M2.OptionalMatchedType == HTTPHeaders, M3.MatchedType == HTTPMethod, M4.OptionalMatchedType == R, M5.MatchedType == ParameterEncoder, M6.MatchedType == T.Type {
            let matchers: [Cuckoo.ParameterMatcher<(URL, HTTPHeaders?, HTTPMethod, R?, ParameterEncoder, T.Type)>] = [wrap(matchable: p0) { $0.0 }, wrap(matchable: p1) { $0.1 }, wrap(matchable: p2) { $0.2 }, wrap(matchable: p3) { $0.3 }, wrap(matchable: p4) { $0.4 }, wrap(matchable: p5) { $0.5 }]
            return .init(stub: cuckoo_manager.createStub(for: MockNetworkClientProtocol.self,
                method: "request<T: Codable, R: Encodable> (url p0: URL, headers p1: HTTPHeaders?, method p2: HTTPMethod, parameters p3: R?, encoder p4: ParameterEncoder, type p5: T.Type) async throws -> T",
                parameterMatchers: matchers
            ))
        }
    }

    public struct __VerificationProxy_NetworkClientProtocol: Cuckoo.VerificationProxy {
        private let cuckoo_manager: Cuckoo.MockManager
        private let callMatcher: Cuckoo.CallMatcher
        private let sourceLocation: Cuckoo.SourceLocation
    
        public init(manager: Cuckoo.MockManager, callMatcher: Cuckoo.CallMatcher, sourceLocation: Cuckoo.SourceLocation) {
            self.cuckoo_manager = manager
            self.callMatcher = callMatcher
            self.sourceLocation = sourceLocation
        }
        
        
        @discardableResult
        func request<M1: Cuckoo.Matchable, M2: Cuckoo.OptionalMatchable, M3: Cuckoo.Matchable, M4: Cuckoo.OptionalMatchable, M5: Cuckoo.Matchable, M6: Cuckoo.Matchable, T: Codable, R: Encodable>(url p0: M1, headers p1: M2, method p2: M3, parameters p3: M4, encoder p4: M5, type p5: M6) -> Cuckoo.__DoNotUse<(URL, HTTPHeaders?, HTTPMethod, R?, ParameterEncoder, T.Type), T> where M1.MatchedType == URL, M2.OptionalMatchedType == HTTPHeaders, M3.MatchedType == HTTPMethod, M4.OptionalMatchedType == R, M5.MatchedType == ParameterEncoder, M6.MatchedType == T.Type {
            let matchers: [Cuckoo.ParameterMatcher<(URL, HTTPHeaders?, HTTPMethod, R?, ParameterEncoder, T.Type)>] = [wrap(matchable: p0) { $0.0 }, wrap(matchable: p1) { $0.1 }, wrap(matchable: p2) { $0.2 }, wrap(matchable: p3) { $0.3 }, wrap(matchable: p4) { $0.4 }, wrap(matchable: p5) { $0.5 }]
            return cuckoo_manager.verify(
                "request<T: Codable, R: Encodable> (url p0: URL, headers p1: HTTPHeaders?, method p2: HTTPMethod, parameters p3: R?, encoder p4: ParameterEncoder, type p5: T.Type) async throws -> T",
                callMatcher: callMatcher,
                parameterMatchers: matchers,
                sourceLocation: sourceLocation
            )
        }
    }
}

public class NetworkClientProtocolStub:NetworkClientProtocol, @unchecked Sendable {


    
    public func request<T: Codable, R: Encodable> (url p0: URL, headers p1: HTTPHeaders?, method p2: HTTPMethod, parameters p3: R?, encoder p4: ParameterEncoder, type p5: T.Type) async throws -> T {
        return DefaultValueRegistry.defaultValue(for: (T).self)
    }
}




// MARK: - Mocks generated from file: 'Sources/Networking/Client/SessionProtocol.swift' at 2026-01-17 23:00:52 +0000

import Cuckoo
import Alamofire
import Foundation
@testable import Core

public class MockSessionProtocol: SessionProtocol, Cuckoo.ProtocolMock, @unchecked Sendable {
    public typealias MocksType = any SessionProtocol
    public typealias Stubbing = __StubbingProxy_SessionProtocol
    public typealias Verification = __VerificationProxy_SessionProtocol

    // Original typealiases

    public let cuckoo_manager = Cuckoo.MockManager.preconfiguredManager ?? Cuckoo.MockManager(hasParent: false)

    private var __defaultImplStub: (any SessionProtocol)?

    public func enableDefaultImplementation(_ stub: any SessionProtocol) {
        __defaultImplStub = stub
        cuckoo_manager.enableDefaultStubImplementation()
    }


    public func request<T: Encodable> (_ p0: URLConvertible, method p1: HTTPMethod, headers p2: HTTPHeaders?, parameters p3: T?, encoder p4: ParameterEncoder) -> DataRequestProtocol {
        return cuckoo_manager.call(
            "request<T: Encodable> (_ p0: URLConvertible, method p1: HTTPMethod, headers p2: HTTPHeaders?, parameters p3: T?, encoder p4: ParameterEncoder) -> DataRequestProtocol",
            parameters: (p0, p1, p2, p3, p4),
            escapingParameters: (p0, p1, p2, p3, p4),
            superclassCall: Cuckoo.MockManager.crashOnProtocolSuperclassCall(),
            defaultCall: __defaultImplStub!.request(p0, method: p1, headers: p2, parameters: p3, encoder: p4)
        )
    }

    public struct __StubbingProxy_SessionProtocol: Cuckoo.StubbingProxy {
        private let cuckoo_manager: Cuckoo.MockManager
    
        public init(manager: Cuckoo.MockManager) {
            self.cuckoo_manager = manager
        }
        
        func request<M1: Cuckoo.Matchable, M2: Cuckoo.Matchable, M3: Cuckoo.OptionalMatchable, M4: Cuckoo.OptionalMatchable, M5: Cuckoo.Matchable, T: Encodable>(_ p0: M1, method p1: M2, headers p2: M3, parameters p3: M4, encoder p4: M5) -> Cuckoo.ProtocolStubFunction<(URLConvertible, HTTPMethod, HTTPHeaders?, T?, ParameterEncoder), DataRequestProtocol> where M1.MatchedType == URLConvertible, M2.MatchedType == HTTPMethod, M3.OptionalMatchedType == HTTPHeaders, M4.OptionalMatchedType == T, M5.MatchedType == ParameterEncoder {
            let matchers: [Cuckoo.ParameterMatcher<(URLConvertible, HTTPMethod, HTTPHeaders?, T?, ParameterEncoder)>] = [wrap(matchable: p0) { $0.0 }, wrap(matchable: p1) { $0.1 }, wrap(matchable: p2) { $0.2 }, wrap(matchable: p3) { $0.3 }, wrap(matchable: p4) { $0.4 }]
            return .init(stub: cuckoo_manager.createStub(for: MockSessionProtocol.self,
                method: "request<T: Encodable> (_ p0: URLConvertible, method p1: HTTPMethod, headers p2: HTTPHeaders?, parameters p3: T?, encoder p4: ParameterEncoder) -> DataRequestProtocol",
                parameterMatchers: matchers
            ))
        }
    }

    public struct __VerificationProxy_SessionProtocol: Cuckoo.VerificationProxy {
        private let cuckoo_manager: Cuckoo.MockManager
        private let callMatcher: Cuckoo.CallMatcher
        private let sourceLocation: Cuckoo.SourceLocation
    
        public init(manager: Cuckoo.MockManager, callMatcher: Cuckoo.CallMatcher, sourceLocation: Cuckoo.SourceLocation) {
            self.cuckoo_manager = manager
            self.callMatcher = callMatcher
            self.sourceLocation = sourceLocation
        }
        
        
        @discardableResult
        func request<M1: Cuckoo.Matchable, M2: Cuckoo.Matchable, M3: Cuckoo.OptionalMatchable, M4: Cuckoo.OptionalMatchable, M5: Cuckoo.Matchable, T: Encodable>(_ p0: M1, method p1: M2, headers p2: M3, parameters p3: M4, encoder p4: M5) -> Cuckoo.__DoNotUse<(URLConvertible, HTTPMethod, HTTPHeaders?, T?, ParameterEncoder), DataRequestProtocol> where M1.MatchedType == URLConvertible, M2.MatchedType == HTTPMethod, M3.OptionalMatchedType == HTTPHeaders, M4.OptionalMatchedType == T, M5.MatchedType == ParameterEncoder {
            let matchers: [Cuckoo.ParameterMatcher<(URLConvertible, HTTPMethod, HTTPHeaders?, T?, ParameterEncoder)>] = [wrap(matchable: p0) { $0.0 }, wrap(matchable: p1) { $0.1 }, wrap(matchable: p2) { $0.2 }, wrap(matchable: p3) { $0.3 }, wrap(matchable: p4) { $0.4 }]
            return cuckoo_manager.verify(
                "request<T: Encodable> (_ p0: URLConvertible, method p1: HTTPMethod, headers p2: HTTPHeaders?, parameters p3: T?, encoder p4: ParameterEncoder) -> DataRequestProtocol",
                callMatcher: callMatcher,
                parameterMatchers: matchers,
                sourceLocation: sourceLocation
            )
        }
    }
}

public class SessionProtocolStub:SessionProtocol, @unchecked Sendable {


    
    public func request<T: Encodable> (_ p0: URLConvertible, method p1: HTTPMethod, headers p2: HTTPHeaders?, parameters p3: T?, encoder p4: ParameterEncoder) -> DataRequestProtocol {
        return DefaultValueRegistry.defaultValue(for: (DataRequestProtocol).self)
    }
}




// MARK: - Mocks generated from file: 'Sources/Networking/Services/StarlingBankApiServiceProtocol.swift' at 2026-01-17 23:00:52 +0000

import Cuckoo
import Foundation
@testable import Core

public class MockStarlingBankApiServiceProtocol: StarlingBankApiServiceProtocol, Cuckoo.ProtocolMock, @unchecked Sendable {
    public typealias MocksType = any StarlingBankApiServiceProtocol
    public typealias Stubbing = __StubbingProxy_StarlingBankApiServiceProtocol
    public typealias Verification = __VerificationProxy_StarlingBankApiServiceProtocol

    // Original typealiases

    public let cuckoo_manager = Cuckoo.MockManager.preconfiguredManager ?? Cuckoo.MockManager(hasParent: false)

    private var __defaultImplStub: (any StarlingBankApiServiceProtocol)?

    public func enableDefaultImplementation(_ stub: any StarlingBankApiServiceProtocol) {
        __defaultImplStub = stub
        cuckoo_manager.enableDefaultStubImplementation()
    }


    public func fetchAccountHolder() async throws -> AccountHolderDto {
        return try await cuckoo_manager.callThrows(
            "fetchAccountHolder() async throws -> AccountHolderDto",
            parameters: (),
            escapingParameters: (),
            errorType: Swift.Error.self,
            superclassCall: Cuckoo.MockManager.crashOnProtocolSuperclassCall(),
            defaultCall: await __defaultImplStub!.fetchAccountHolder()
        )
    }

    public func fetchIndividual() async throws -> IndividualDto {
        return try await cuckoo_manager.callThrows(
            "fetchIndividual() async throws -> IndividualDto",
            parameters: (),
            escapingParameters: (),
            errorType: Swift.Error.self,
            superclassCall: Cuckoo.MockManager.crashOnProtocolSuperclassCall(),
            defaultCall: await __defaultImplStub!.fetchIndividual()
        )
    }

    public func fetchAccounts() async throws -> AccountsResponseDto {
        return try await cuckoo_manager.callThrows(
            "fetchAccounts() async throws -> AccountsResponseDto",
            parameters: (),
            escapingParameters: (),
            errorType: Swift.Error.self,
            superclassCall: Cuckoo.MockManager.crashOnProtocolSuperclassCall(),
            defaultCall: await __defaultImplStub!.fetchAccounts()
        )
    }

    public func fetchFeed(accountUid p0: String, categoryUid p1: String, changesSince p2: String) async throws -> FeedResponseDto {
        return try await cuckoo_manager.callThrows(
            "fetchFeed(accountUid p0: String, categoryUid p1: String, changesSince p2: String) async throws -> FeedResponseDto",
            parameters: (p0, p1, p2),
            escapingParameters: (p0, p1, p2),
            errorType: Swift.Error.self,
            superclassCall: Cuckoo.MockManager.crashOnProtocolSuperclassCall(),
            defaultCall: await __defaultImplStub!.fetchFeed(accountUid: p0, categoryUid: p1, changesSince: p2)
        )
    }

    public func fetchSettledTransactionsBetween(accountUid p0: String, minDate p1: String, maxDate p2: String) async throws -> FeedResponseDto {
        return try await cuckoo_manager.callThrows(
            "fetchSettledTransactionsBetween(accountUid p0: String, minDate p1: String, maxDate p2: String) async throws -> FeedResponseDto",
            parameters: (p0, p1, p2),
            escapingParameters: (p0, p1, p2),
            errorType: Swift.Error.self,
            superclassCall: Cuckoo.MockManager.crashOnProtocolSuperclassCall(),
            defaultCall: await __defaultImplStub!.fetchSettledTransactionsBetween(accountUid: p0, minDate: p1, maxDate: p2)
        )
    }

    public func fetchBalance(accountUid p0: String) async throws -> BalanceDto {
        return try await cuckoo_manager.callThrows(
            "fetchBalance(accountUid p0: String) async throws -> BalanceDto",
            parameters: (p0),
            escapingParameters: (p0),
            errorType: Swift.Error.self,
            superclassCall: Cuckoo.MockManager.crashOnProtocolSuperclassCall(),
            defaultCall: await __defaultImplStub!.fetchBalance(accountUid: p0)
        )
    }

    public func fetchSavingsGoals(accountUid p0: String) async throws -> SavingsGoalResponseDto {
        return try await cuckoo_manager.callThrows(
            "fetchSavingsGoals(accountUid p0: String) async throws -> SavingsGoalResponseDto",
            parameters: (p0),
            escapingParameters: (p0),
            errorType: Swift.Error.self,
            superclassCall: Cuckoo.MockManager.crashOnProtocolSuperclassCall(),
            defaultCall: await __defaultImplStub!.fetchSavingsGoals(accountUid: p0)
        )
    }

    public func createSavingsGoal(accountUid p0: String, using p1: CreateSavingsGoalRequestDto) async throws -> SavingsGoalResponseDto {
        return try await cuckoo_manager.callThrows(
            "createSavingsGoal(accountUid p0: String, using p1: CreateSavingsGoalRequestDto) async throws -> SavingsGoalResponseDto",
            parameters: (p0, p1),
            escapingParameters: (p0, p1),
            errorType: Swift.Error.self,
            superclassCall: Cuckoo.MockManager.crashOnProtocolSuperclassCall(),
            defaultCall: await __defaultImplStub!.createSavingsGoal(accountUid: p0, using: p1)
        )
    }

    public struct __StubbingProxy_StarlingBankApiServiceProtocol: Cuckoo.StubbingProxy {
        private let cuckoo_manager: Cuckoo.MockManager
    
        public init(manager: Cuckoo.MockManager) {
            self.cuckoo_manager = manager
        }
        
        func fetchAccountHolder() -> Cuckoo.ProtocolStubThrowingFunction<(), AccountHolderDto,Swift.Error> {
            let matchers: [Cuckoo.ParameterMatcher<Void>] = []
            return .init(stub: cuckoo_manager.createStub(for: MockStarlingBankApiServiceProtocol.self,
                method: "fetchAccountHolder() async throws -> AccountHolderDto",
                parameterMatchers: matchers
            ))
        }
        
        func fetchIndividual() -> Cuckoo.ProtocolStubThrowingFunction<(), IndividualDto,Swift.Error> {
            let matchers: [Cuckoo.ParameterMatcher<Void>] = []
            return .init(stub: cuckoo_manager.createStub(for: MockStarlingBankApiServiceProtocol.self,
                method: "fetchIndividual() async throws -> IndividualDto",
                parameterMatchers: matchers
            ))
        }
        
        func fetchAccounts() -> Cuckoo.ProtocolStubThrowingFunction<(), AccountsResponseDto,Swift.Error> {
            let matchers: [Cuckoo.ParameterMatcher<Void>] = []
            return .init(stub: cuckoo_manager.createStub(for: MockStarlingBankApiServiceProtocol.self,
                method: "fetchAccounts() async throws -> AccountsResponseDto",
                parameterMatchers: matchers
            ))
        }
        
        func fetchFeed<M1: Cuckoo.Matchable, M2: Cuckoo.Matchable, M3: Cuckoo.Matchable>(accountUid p0: M1, categoryUid p1: M2, changesSince p2: M3) -> Cuckoo.ProtocolStubThrowingFunction<(String, String, String), FeedResponseDto,Swift.Error> where M1.MatchedType == String, M2.MatchedType == String, M3.MatchedType == String {
            let matchers: [Cuckoo.ParameterMatcher<(String, String, String)>] = [wrap(matchable: p0) { $0.0 }, wrap(matchable: p1) { $0.1 }, wrap(matchable: p2) { $0.2 }]
            return .init(stub: cuckoo_manager.createStub(for: MockStarlingBankApiServiceProtocol.self,
                method: "fetchFeed(accountUid p0: String, categoryUid p1: String, changesSince p2: String) async throws -> FeedResponseDto",
                parameterMatchers: matchers
            ))
        }
        
        func fetchSettledTransactionsBetween<M1: Cuckoo.Matchable, M2: Cuckoo.Matchable, M3: Cuckoo.Matchable>(accountUid p0: M1, minDate p1: M2, maxDate p2: M3) -> Cuckoo.ProtocolStubThrowingFunction<(String, String, String), FeedResponseDto,Swift.Error> where M1.MatchedType == String, M2.MatchedType == String, M3.MatchedType == String {
            let matchers: [Cuckoo.ParameterMatcher<(String, String, String)>] = [wrap(matchable: p0) { $0.0 }, wrap(matchable: p1) { $0.1 }, wrap(matchable: p2) { $0.2 }]
            return .init(stub: cuckoo_manager.createStub(for: MockStarlingBankApiServiceProtocol.self,
                method: "fetchSettledTransactionsBetween(accountUid p0: String, minDate p1: String, maxDate p2: String) async throws -> FeedResponseDto",
                parameterMatchers: matchers
            ))
        }
        
        func fetchBalance<M1: Cuckoo.Matchable>(accountUid p0: M1) -> Cuckoo.ProtocolStubThrowingFunction<(String), BalanceDto,Swift.Error> where M1.MatchedType == String {
            let matchers: [Cuckoo.ParameterMatcher<(String)>] = [wrap(matchable: p0) { $0 }]
            return .init(stub: cuckoo_manager.createStub(for: MockStarlingBankApiServiceProtocol.self,
                method: "fetchBalance(accountUid p0: String) async throws -> BalanceDto",
                parameterMatchers: matchers
            ))
        }
        
        func fetchSavingsGoals<M1: Cuckoo.Matchable>(accountUid p0: M1) -> Cuckoo.ProtocolStubThrowingFunction<(String), SavingsGoalResponseDto,Swift.Error> where M1.MatchedType == String {
            let matchers: [Cuckoo.ParameterMatcher<(String)>] = [wrap(matchable: p0) { $0 }]
            return .init(stub: cuckoo_manager.createStub(for: MockStarlingBankApiServiceProtocol.self,
                method: "fetchSavingsGoals(accountUid p0: String) async throws -> SavingsGoalResponseDto",
                parameterMatchers: matchers
            ))
        }
        
        func createSavingsGoal<M1: Cuckoo.Matchable, M2: Cuckoo.Matchable>(accountUid p0: M1, using p1: M2) -> Cuckoo.ProtocolStubThrowingFunction<(String, CreateSavingsGoalRequestDto), SavingsGoalResponseDto,Swift.Error> where M1.MatchedType == String, M2.MatchedType == CreateSavingsGoalRequestDto {
            let matchers: [Cuckoo.ParameterMatcher<(String, CreateSavingsGoalRequestDto)>] = [wrap(matchable: p0) { $0.0 }, wrap(matchable: p1) { $0.1 }]
            return .init(stub: cuckoo_manager.createStub(for: MockStarlingBankApiServiceProtocol.self,
                method: "createSavingsGoal(accountUid p0: String, using p1: CreateSavingsGoalRequestDto) async throws -> SavingsGoalResponseDto",
                parameterMatchers: matchers
            ))
        }
    }

    public struct __VerificationProxy_StarlingBankApiServiceProtocol: Cuckoo.VerificationProxy {
        private let cuckoo_manager: Cuckoo.MockManager
        private let callMatcher: Cuckoo.CallMatcher
        private let sourceLocation: Cuckoo.SourceLocation
    
        public init(manager: Cuckoo.MockManager, callMatcher: Cuckoo.CallMatcher, sourceLocation: Cuckoo.SourceLocation) {
            self.cuckoo_manager = manager
            self.callMatcher = callMatcher
            self.sourceLocation = sourceLocation
        }
        
        
        @discardableResult
        func fetchAccountHolder() -> Cuckoo.__DoNotUse<(), AccountHolderDto> {
            let matchers: [Cuckoo.ParameterMatcher<Void>] = []
            return cuckoo_manager.verify(
                "fetchAccountHolder() async throws -> AccountHolderDto",
                callMatcher: callMatcher,
                parameterMatchers: matchers,
                sourceLocation: sourceLocation
            )
        }
        
        
        @discardableResult
        func fetchIndividual() -> Cuckoo.__DoNotUse<(), IndividualDto> {
            let matchers: [Cuckoo.ParameterMatcher<Void>] = []
            return cuckoo_manager.verify(
                "fetchIndividual() async throws -> IndividualDto",
                callMatcher: callMatcher,
                parameterMatchers: matchers,
                sourceLocation: sourceLocation
            )
        }
        
        
        @discardableResult
        func fetchAccounts() -> Cuckoo.__DoNotUse<(), AccountsResponseDto> {
            let matchers: [Cuckoo.ParameterMatcher<Void>] = []
            return cuckoo_manager.verify(
                "fetchAccounts() async throws -> AccountsResponseDto",
                callMatcher: callMatcher,
                parameterMatchers: matchers,
                sourceLocation: sourceLocation
            )
        }
        
        
        @discardableResult
        func fetchFeed<M1: Cuckoo.Matchable, M2: Cuckoo.Matchable, M3: Cuckoo.Matchable>(accountUid p0: M1, categoryUid p1: M2, changesSince p2: M3) -> Cuckoo.__DoNotUse<(String, String, String), FeedResponseDto> where M1.MatchedType == String, M2.MatchedType == String, M3.MatchedType == String {
            let matchers: [Cuckoo.ParameterMatcher<(String, String, String)>] = [wrap(matchable: p0) { $0.0 }, wrap(matchable: p1) { $0.1 }, wrap(matchable: p2) { $0.2 }]
            return cuckoo_manager.verify(
                "fetchFeed(accountUid p0: String, categoryUid p1: String, changesSince p2: String) async throws -> FeedResponseDto",
                callMatcher: callMatcher,
                parameterMatchers: matchers,
                sourceLocation: sourceLocation
            )
        }
        
        
        @discardableResult
        func fetchSettledTransactionsBetween<M1: Cuckoo.Matchable, M2: Cuckoo.Matchable, M3: Cuckoo.Matchable>(accountUid p0: M1, minDate p1: M2, maxDate p2: M3) -> Cuckoo.__DoNotUse<(String, String, String), FeedResponseDto> where M1.MatchedType == String, M2.MatchedType == String, M3.MatchedType == String {
            let matchers: [Cuckoo.ParameterMatcher<(String, String, String)>] = [wrap(matchable: p0) { $0.0 }, wrap(matchable: p1) { $0.1 }, wrap(matchable: p2) { $0.2 }]
            return cuckoo_manager.verify(
                "fetchSettledTransactionsBetween(accountUid p0: String, minDate p1: String, maxDate p2: String) async throws -> FeedResponseDto",
                callMatcher: callMatcher,
                parameterMatchers: matchers,
                sourceLocation: sourceLocation
            )
        }
        
        
        @discardableResult
        func fetchBalance<M1: Cuckoo.Matchable>(accountUid p0: M1) -> Cuckoo.__DoNotUse<(String), BalanceDto> where M1.MatchedType == String {
            let matchers: [Cuckoo.ParameterMatcher<(String)>] = [wrap(matchable: p0) { $0 }]
            return cuckoo_manager.verify(
                "fetchBalance(accountUid p0: String) async throws -> BalanceDto",
                callMatcher: callMatcher,
                parameterMatchers: matchers,
                sourceLocation: sourceLocation
            )
        }
        
        
        @discardableResult
        func fetchSavingsGoals<M1: Cuckoo.Matchable>(accountUid p0: M1) -> Cuckoo.__DoNotUse<(String), SavingsGoalResponseDto> where M1.MatchedType == String {
            let matchers: [Cuckoo.ParameterMatcher<(String)>] = [wrap(matchable: p0) { $0 }]
            return cuckoo_manager.verify(
                "fetchSavingsGoals(accountUid p0: String) async throws -> SavingsGoalResponseDto",
                callMatcher: callMatcher,
                parameterMatchers: matchers,
                sourceLocation: sourceLocation
            )
        }
        
        
        @discardableResult
        func createSavingsGoal<M1: Cuckoo.Matchable, M2: Cuckoo.Matchable>(accountUid p0: M1, using p1: M2) -> Cuckoo.__DoNotUse<(String, CreateSavingsGoalRequestDto), SavingsGoalResponseDto> where M1.MatchedType == String, M2.MatchedType == CreateSavingsGoalRequestDto {
            let matchers: [Cuckoo.ParameterMatcher<(String, CreateSavingsGoalRequestDto)>] = [wrap(matchable: p0) { $0.0 }, wrap(matchable: p1) { $0.1 }]
            return cuckoo_manager.verify(
                "createSavingsGoal(accountUid p0: String, using p1: CreateSavingsGoalRequestDto) async throws -> SavingsGoalResponseDto",
                callMatcher: callMatcher,
                parameterMatchers: matchers,
                sourceLocation: sourceLocation
            )
        }
    }
}

public class StarlingBankApiServiceProtocolStub:StarlingBankApiServiceProtocol, @unchecked Sendable {


    
    public func fetchAccountHolder() async throws -> AccountHolderDto {
        return DefaultValueRegistry.defaultValue(for: (AccountHolderDto).self)
    }
    
    public func fetchIndividual() async throws -> IndividualDto {
        return DefaultValueRegistry.defaultValue(for: (IndividualDto).self)
    }
    
    public func fetchAccounts() async throws -> AccountsResponseDto {
        return DefaultValueRegistry.defaultValue(for: (AccountsResponseDto).self)
    }
    
    public func fetchFeed(accountUid p0: String, categoryUid p1: String, changesSince p2: String) async throws -> FeedResponseDto {
        return DefaultValueRegistry.defaultValue(for: (FeedResponseDto).self)
    }
    
    public func fetchSettledTransactionsBetween(accountUid p0: String, minDate p1: String, maxDate p2: String) async throws -> FeedResponseDto {
        return DefaultValueRegistry.defaultValue(for: (FeedResponseDto).self)
    }
    
    public func fetchBalance(accountUid p0: String) async throws -> BalanceDto {
        return DefaultValueRegistry.defaultValue(for: (BalanceDto).self)
    }
    
    public func fetchSavingsGoals(accountUid p0: String) async throws -> SavingsGoalResponseDto {
        return DefaultValueRegistry.defaultValue(for: (SavingsGoalResponseDto).self)
    }
    
    public func createSavingsGoal(accountUid p0: String, using p1: CreateSavingsGoalRequestDto) async throws -> SavingsGoalResponseDto {
        return DefaultValueRegistry.defaultValue(for: (SavingsGoalResponseDto).self)
    }
}




// MARK: - Mocks generated from file: 'Sources/PersistenceStore/PersistenceStoreProtocol.swift' at 2026-01-17 23:00:52 +0000

import Cuckoo
import Foundation
import RealmSwift
@testable import Core

public class MockPersistenceStoreProtocol: PersistenceStoreProtocol, Cuckoo.ProtocolMock, @unchecked Sendable {
    public typealias MocksType = any PersistenceStoreProtocol
    public typealias Stubbing = __StubbingProxy_PersistenceStoreProtocol
    public typealias Verification = __VerificationProxy_PersistenceStoreProtocol

    // Original typealiases

    public let cuckoo_manager = Cuckoo.MockManager.preconfiguredManager ?? Cuckoo.MockManager(hasParent: false)

    private var __defaultImplStub: (any PersistenceStoreProtocol)?

    public func enableDefaultImplementation(_ stub: any PersistenceStoreProtocol) {
        __defaultImplStub = stub
        cuckoo_manager.enableDefaultStubImplementation()
    }


    public func save<T: Object> (_ p0: T) throws {
        return try cuckoo_manager.callThrows(
            "save<T: Object> (_ p0: T) throws",
            parameters: (p0),
            escapingParameters: (p0),
            errorType: Swift.Error.self,
            superclassCall: Cuckoo.MockManager.crashOnProtocolSuperclassCall(),
            defaultCall: __defaultImplStub!.save(p0)
        )
    }

    public func save<T: Object> (_ p0: [T]) throws {
        return try cuckoo_manager.callThrows(
            "save<T: Object> (_ p0: [T]) throws",
            parameters: (p0),
            escapingParameters: (p0),
            errorType: Swift.Error.self,
            superclassCall: Cuckoo.MockManager.crashOnProtocolSuperclassCall(),
            defaultCall: __defaultImplStub!.save(p0)
        )
    }

    public func fetch<T: Object> (_ p0: T.Type, filter p1: NSPredicate?) throws -> [T] {
        return try cuckoo_manager.callThrows(
            "fetch<T: Object> (_ p0: T.Type, filter p1: NSPredicate?) throws -> [T]",
            parameters: (p0, p1),
            escapingParameters: (p0, p1),
            errorType: Swift.Error.self,
            superclassCall: Cuckoo.MockManager.crashOnProtocolSuperclassCall(),
            defaultCall: __defaultImplStub!.fetch(p0, filter: p1)
        )
    }

    public func deleteAll<T: Object> (_ p0: T.Type) throws {
        return try cuckoo_manager.callThrows(
            "deleteAll<T: Object> (_ p0: T.Type) throws",
            parameters: (p0),
            escapingParameters: (p0),
            errorType: Swift.Error.self,
            superclassCall: Cuckoo.MockManager.crashOnProtocolSuperclassCall(),
            defaultCall: __defaultImplStub!.deleteAll(p0)
        )
    }

    public struct __StubbingProxy_PersistenceStoreProtocol: Cuckoo.StubbingProxy {
        private let cuckoo_manager: Cuckoo.MockManager
    
        public init(manager: Cuckoo.MockManager) {
            self.cuckoo_manager = manager
        }
        
        func save<M1: Cuckoo.Matchable, T: Object>(_ p0: M1) -> Cuckoo.ProtocolStubNoReturnThrowingFunction<(T),Swift.Error> where M1.MatchedType == T {
            let matchers: [Cuckoo.ParameterMatcher<(T)>] = [wrap(matchable: p0) { $0 }]
            return .init(stub: cuckoo_manager.createStub(for: MockPersistenceStoreProtocol.self,
                method: "save<T: Object> (_ p0: T) throws",
                parameterMatchers: matchers
            ))
        }
        
        func save<M1: Cuckoo.Matchable, T: Object>(_ p0: M1) -> Cuckoo.ProtocolStubNoReturnThrowingFunction<([T]),Swift.Error> where M1.MatchedType == [T] {
            let matchers: [Cuckoo.ParameterMatcher<([T])>] = [wrap(matchable: p0) { $0 }]
            return .init(stub: cuckoo_manager.createStub(for: MockPersistenceStoreProtocol.self,
                method: "save<T: Object> (_ p0: [T]) throws",
                parameterMatchers: matchers
            ))
        }
        
        func fetch<M1: Cuckoo.Matchable, M2: Cuckoo.OptionalMatchable, T: Object>(_ p0: M1, filter p1: M2) -> Cuckoo.ProtocolStubThrowingFunction<(T.Type, NSPredicate?), [T],Swift.Error> where M1.MatchedType == T.Type, M2.OptionalMatchedType == NSPredicate {
            let matchers: [Cuckoo.ParameterMatcher<(T.Type, NSPredicate?)>] = [wrap(matchable: p0) { $0.0 }, wrap(matchable: p1) { $0.1 }]
            return .init(stub: cuckoo_manager.createStub(for: MockPersistenceStoreProtocol.self,
                method: "fetch<T: Object> (_ p0: T.Type, filter p1: NSPredicate?) throws -> [T]",
                parameterMatchers: matchers
            ))
        }
        
        func deleteAll<M1: Cuckoo.Matchable, T: Object>(_ p0: M1) -> Cuckoo.ProtocolStubNoReturnThrowingFunction<(T.Type),Swift.Error> where M1.MatchedType == T.Type {
            let matchers: [Cuckoo.ParameterMatcher<(T.Type)>] = [wrap(matchable: p0) { $0 }]
            return .init(stub: cuckoo_manager.createStub(for: MockPersistenceStoreProtocol.self,
                method: "deleteAll<T: Object> (_ p0: T.Type) throws",
                parameterMatchers: matchers
            ))
        }
    }

    public struct __VerificationProxy_PersistenceStoreProtocol: Cuckoo.VerificationProxy {
        private let cuckoo_manager: Cuckoo.MockManager
        private let callMatcher: Cuckoo.CallMatcher
        private let sourceLocation: Cuckoo.SourceLocation
    
        public init(manager: Cuckoo.MockManager, callMatcher: Cuckoo.CallMatcher, sourceLocation: Cuckoo.SourceLocation) {
            self.cuckoo_manager = manager
            self.callMatcher = callMatcher
            self.sourceLocation = sourceLocation
        }
        
        
        @discardableResult
        func save<M1: Cuckoo.Matchable, T: Object>(_ p0: M1) -> Cuckoo.__DoNotUse<(T), Void> where M1.MatchedType == T {
            let matchers: [Cuckoo.ParameterMatcher<(T)>] = [wrap(matchable: p0) { $0 }]
            return cuckoo_manager.verify(
                "save<T: Object> (_ p0: T) throws",
                callMatcher: callMatcher,
                parameterMatchers: matchers,
                sourceLocation: sourceLocation
            )
        }
        
        
        @discardableResult
        func save<M1: Cuckoo.Matchable, T: Object>(_ p0: M1) -> Cuckoo.__DoNotUse<([T]), Void> where M1.MatchedType == [T] {
            let matchers: [Cuckoo.ParameterMatcher<([T])>] = [wrap(matchable: p0) { $0 }]
            return cuckoo_manager.verify(
                "save<T: Object> (_ p0: [T]) throws",
                callMatcher: callMatcher,
                parameterMatchers: matchers,
                sourceLocation: sourceLocation
            )
        }
        
        
        @discardableResult
        func fetch<M1: Cuckoo.Matchable, M2: Cuckoo.OptionalMatchable, T: Object>(_ p0: M1, filter p1: M2) -> Cuckoo.__DoNotUse<(T.Type, NSPredicate?), [T]> where M1.MatchedType == T.Type, M2.OptionalMatchedType == NSPredicate {
            let matchers: [Cuckoo.ParameterMatcher<(T.Type, NSPredicate?)>] = [wrap(matchable: p0) { $0.0 }, wrap(matchable: p1) { $0.1 }]
            return cuckoo_manager.verify(
                "fetch<T: Object> (_ p0: T.Type, filter p1: NSPredicate?) throws -> [T]",
                callMatcher: callMatcher,
                parameterMatchers: matchers,
                sourceLocation: sourceLocation
            )
        }
        
        
        @discardableResult
        func deleteAll<M1: Cuckoo.Matchable, T: Object>(_ p0: M1) -> Cuckoo.__DoNotUse<(T.Type), Void> where M1.MatchedType == T.Type {
            let matchers: [Cuckoo.ParameterMatcher<(T.Type)>] = [wrap(matchable: p0) { $0 }]
            return cuckoo_manager.verify(
                "deleteAll<T: Object> (_ p0: T.Type) throws",
                callMatcher: callMatcher,
                parameterMatchers: matchers,
                sourceLocation: sourceLocation
            )
        }
    }
}

public class PersistenceStoreProtocolStub:PersistenceStoreProtocol, @unchecked Sendable {


    
    public func save<T: Object> (_ p0: T) throws {
        return DefaultValueRegistry.defaultValue(for: (Void).self)
    }
    
    public func save<T: Object> (_ p0: [T]) throws {
        return DefaultValueRegistry.defaultValue(for: (Void).self)
    }
    
    public func fetch<T: Object> (_ p0: T.Type, filter p1: NSPredicate?) throws -> [T] {
        return DefaultValueRegistry.defaultValue(for: ([T]).self)
    }
    
    public func deleteAll<T: Object> (_ p0: T.Type) throws {
        return DefaultValueRegistry.defaultValue(for: (Void).self)
    }
}


