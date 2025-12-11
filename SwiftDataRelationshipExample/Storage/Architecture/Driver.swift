//
//  Driver.swift
//  MovieSwiftUI
//
//  Created by Work on 15/03/2023.
//

import Combine
import Foundation

public typealias Driver<T> = AnyPublisher<T, Never>

extension Publisher {
    
    public func asDriver() -> Driver<Output> {
        self.catch { _ in Empty() }
            .receive(on: RunLoop.main)
            .eraseToAnyPublisher()
    }
}

extension Driver {
    
    public static func justD(_ output: Output) -> Driver<Output> {
        return Just(output)
            .asDriver()
    }
}
