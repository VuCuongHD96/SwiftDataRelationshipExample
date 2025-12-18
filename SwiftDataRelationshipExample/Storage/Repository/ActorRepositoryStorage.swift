//
//  ActorRepositoryStorage.swift
//  SwiftDataRelationshipExample
//
//  Created by sun on 11/12/25.
//

struct ActorRepositoryStorage: SwiftDataBaseRepositoryType {
    
    typealias T = ActorStorage
    
    func getList() -> Observable<[T]> {
        let request = ActorRequest()
        return getList(input: request)
    }
    
    func insertActor(actor: ActorViewData) {
        let actorStorage = ActorStorage(id: actor.id, name: actor.name)
//        actorStorage.movies.removeAll()
        actorStorage.movies = actor.childrenList.map {
            .init(id: $0.id, name: $0.name)
        }
        insert(object: actorStorage)
    }
    
    func getActor(id: String) -> T? {
        let request = ActorRequest(id: id)
        return getObject(input: request)
    }
}
