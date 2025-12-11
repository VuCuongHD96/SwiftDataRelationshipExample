//
//  SwiftDataBaseRepositoryType.swift
//  MovieSwiftUI
//
//  Created by Work on 26/09/2023.
//

import Combine
import SwiftData

protocol SwiftDataBaseRepositoryType {
    associatedtype T: PersistentModel
}

extension SwiftDataBaseRepositoryType {
    
    var swiftDataManager: SwiftDataManager {
        .shared
    }
}

extension SwiftDataBaseRepositoryType {
    
    func getList<R: SwiftDataBaseRequestType>(input: R) -> Observable<[R.T]> {
        return swiftDataManager.fetch(input: input)
    }
    
    func fetchCount<R: SwiftDataBaseRequestType>(input: R) -> Observable<Int> {
        return swiftDataManager.fetchCount(input: input)
    }
    
    func insert(object: T) {
        swiftDataManager.insert(object: object)
    }
    
    func delete(object: T) {
        swiftDataManager.delete(object: object)
    }
    
    func find<R: SwiftDataBaseRequestType>(input: R) -> Observable<R.T?> {
        getList(input: input)
            .first()
            .flatMap { list -> Observable<R.T?> in
                if list.isEmpty {
                    return Observable.just(nil)
                } else {
                    let firstItem = list.first
                    return Observable.just(firstItem)
                }
            }
            .eraseToAnyPublisher()
    }
    
    func getObject<R: SwiftDataBaseRequestType>(input: R) -> R.T? {
        return swiftDataManager.getObject(input: input)
    }
}
