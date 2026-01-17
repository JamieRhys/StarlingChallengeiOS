// MARK: - Mocks generated from file: 'Home/Sources/Repository/HomeRepositoryProtocol.swift' at 2026-01-17 23:16:16 +0000

import Cuckoo
import Foundation
import Core
@testable import Home

class MockHomeRepositoryProtocol: HomeRepositoryProtocol, Cuckoo.ProtocolMock, @unchecked Sendable {
    typealias MocksType = any HomeRepositoryProtocol
    typealias Stubbing = __StubbingProxy_HomeRepositoryProtocol
    typealias Verification = __VerificationProxy_HomeRepositoryProtocol

    // Original typealiases

    let cuckoo_manager = Cuckoo.MockManager.preconfiguredManager ?? Cuckoo.MockManager(hasParent: false)

    private var __defaultImplStub: (any HomeRepositoryProtocol)?

    func enableDefaultImplementation(_ stub: any HomeRepositoryProtocol) {
        __defaultImplStub = stub
        cuckoo_manager.enableDefaultStubImplementation()
    }


    func fetchAccountHolder() async throws -> AccountHolder {
        return try await cuckoo_manager.callThrows(
            "fetchAccountHolder() async throws -> AccountHolder",
            parameters: (),
            escapingParameters: (),
            errorType: Swift.Error.self,
            superclassCall: Cuckoo.MockManager.crashOnProtocolSuperclassCall(),
            defaultCall: await __defaultImplStub!.fetchAccountHolder()
        )
    }

    func fetchSettledTransactionsBetween(minDate p0: Date, maxDate p1: Date) async throws -> [FeedItem] {
        return try await cuckoo_manager.callThrows(
            "fetchSettledTransactionsBetween(minDate p0: Date, maxDate p1: Date) async throws -> [FeedItem]",
            parameters: (p0, p1),
            escapingParameters: (p0, p1),
            errorType: Swift.Error.self,
            superclassCall: Cuckoo.MockManager.crashOnProtocolSuperclassCall(),
            defaultCall: await __defaultImplStub!.fetchSettledTransactionsBetween(minDate: p0, maxDate: p1)
        )
    }

    struct __StubbingProxy_HomeRepositoryProtocol: Cuckoo.StubbingProxy {
        private let cuckoo_manager: Cuckoo.MockManager
    
        init(manager: Cuckoo.MockManager) {
            self.cuckoo_manager = manager
        }
        
        func fetchAccountHolder() -> Cuckoo.ProtocolStubThrowingFunction<(), AccountHolder,Swift.Error> {
            let matchers: [Cuckoo.ParameterMatcher<Void>] = []
            return .init(stub: cuckoo_manager.createStub(for: MockHomeRepositoryProtocol.self,
                method: "fetchAccountHolder() async throws -> AccountHolder",
                parameterMatchers: matchers
            ))
        }
        
        func fetchSettledTransactionsBetween<M1: Cuckoo.Matchable, M2: Cuckoo.Matchable>(minDate p0: M1, maxDate p1: M2) -> Cuckoo.ProtocolStubThrowingFunction<(Date, Date), [FeedItem],Swift.Error> where M1.MatchedType == Date, M2.MatchedType == Date {
            let matchers: [Cuckoo.ParameterMatcher<(Date, Date)>] = [wrap(matchable: p0) { $0.0 }, wrap(matchable: p1) { $0.1 }]
            return .init(stub: cuckoo_manager.createStub(for: MockHomeRepositoryProtocol.self,
                method: "fetchSettledTransactionsBetween(minDate p0: Date, maxDate p1: Date) async throws -> [FeedItem]",
                parameterMatchers: matchers
            ))
        }
    }

    struct __VerificationProxy_HomeRepositoryProtocol: Cuckoo.VerificationProxy {
        private let cuckoo_manager: Cuckoo.MockManager
        private let callMatcher: Cuckoo.CallMatcher
        private let sourceLocation: Cuckoo.SourceLocation
    
        init(manager: Cuckoo.MockManager, callMatcher: Cuckoo.CallMatcher, sourceLocation: Cuckoo.SourceLocation) {
            self.cuckoo_manager = manager
            self.callMatcher = callMatcher
            self.sourceLocation = sourceLocation
        }
        
        
        @discardableResult
        func fetchAccountHolder() -> Cuckoo.__DoNotUse<(), AccountHolder> {
            let matchers: [Cuckoo.ParameterMatcher<Void>] = []
            return cuckoo_manager.verify(
                "fetchAccountHolder() async throws -> AccountHolder",
                callMatcher: callMatcher,
                parameterMatchers: matchers,
                sourceLocation: sourceLocation
            )
        }
        
        
        @discardableResult
        func fetchSettledTransactionsBetween<M1: Cuckoo.Matchable, M2: Cuckoo.Matchable>(minDate p0: M1, maxDate p1: M2) -> Cuckoo.__DoNotUse<(Date, Date), [FeedItem]> where M1.MatchedType == Date, M2.MatchedType == Date {
            let matchers: [Cuckoo.ParameterMatcher<(Date, Date)>] = [wrap(matchable: p0) { $0.0 }, wrap(matchable: p1) { $0.1 }]
            return cuckoo_manager.verify(
                "fetchSettledTransactionsBetween(minDate p0: Date, maxDate p1: Date) async throws -> [FeedItem]",
                callMatcher: callMatcher,
                parameterMatchers: matchers,
                sourceLocation: sourceLocation
            )
        }
    }
}

class HomeRepositoryProtocolStub:HomeRepositoryProtocol, @unchecked Sendable {


    
    func fetchAccountHolder() async throws -> AccountHolder {
        return DefaultValueRegistry.defaultValue(for: (AccountHolder).self)
    }
    
    func fetchSettledTransactionsBetween(minDate p0: Date, maxDate p1: Date) async throws -> [FeedItem] {
        return DefaultValueRegistry.defaultValue(for: ([FeedItem]).self)
    }
}


