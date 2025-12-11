//
//  Observable.swift
//  MovieSwiftUI
//
//  Created by Work on 15/03/2023.
//

import Combine
import Foundation

public typealias Observable<T> = AnyPublisher<T, Error>

extension Observable where Failure == Error {
    
    public static func just(_ output: Output) -> Observable<Output> {
        return Just(output)
            .asObservable()
    }
}

extension Publisher where Failure == Never {
    
    public func asObservable() -> Observable<Output> {
        self.setFailureType(to: Error.self)
            .receive(on: DispatchQueue.global())
            .eraseToAnyPublisher()
    }
}
