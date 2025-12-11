//
//  SwiftDataManager.swift
//  SwiftDataBase
//
//  Created by Work on 15/6/24.
//

import Foundation
import SwiftData
import Combine

struct SwiftDataManager {
    
    let container: ModelContainer
    private let context: ModelContext
    typealias T = any PersistentModel
    static let shared = SwiftDataManager()
    
    private init() {
        do {
            self.container = try ModelContainerMaker.make()
        } catch(let error) {
            fatalError("Unresolved error \(error), \(error.localizedDescription)")
        }
        context = ModelContext(container)
    }
    
    func fetch<R: SwiftDataBaseRequestType>(input: R) -> Observable<[R.T]> {
        Future<[R.T], Error> { promise in
            do {
                let itemArray = try context.fetch(input.request)
                promise(.success(itemArray))
            } catch(let error) {
                promise(.failure(error))
            }
        }
        .eraseToAnyPublisher()
    }
    
    func fetchCount(input: some SwiftDataBaseRequestType) -> Observable<Int> {
        Future<Int, Error> { promise in
            do {
                let count = try context.fetchCount(input.request)
                promise(.success(count))
            } catch(let error) {
                promise(.failure(error))
            }
        }
        .eraseToAnyPublisher()
    }
    
    func insert(object: T) {
        context.insert(object)
    }
    
    func delete(object: T) {
        context.delete(object)
    }
    
    func delete<T: PersistentModel>(model: T.Type, where predicate: Predicate<T>) {
        do {
            try context.delete(model: T.self, where: predicate)
        } catch {
            
        }
    }
    
    private func getIdentifier<R: SwiftDataBaseRequestType>(input: R) -> PersistentIdentifier? {
        do {
            let identifierList = try context.fetchIdentifiers(input.request)
            return identifierList.first
        } catch {
            return nil
        }
    }
    
    func getObject<R: SwiftDataBaseRequestType>(input: R) -> R.T? {
        if let identifier = getIdentifier(input: input) {
            let object = context.model(for: identifier)
            return object as? R.T
        }
        return nil
    }
    
    func save() -> Observable<Void> {
        Future<Void, Error> { promise in
            do {
                try context.save()
                promise(.success(Void()))
            } catch(let error) {
                promise(.failure(error))
            }
        }
        .eraseToAnyPublisher()
    }
}
