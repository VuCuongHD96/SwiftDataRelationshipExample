//
//  ActorTranslator.swift
//  SwiftDataRelationshipExample
//
//  Created by sun on 11/12/25.
//


struct ActorTranslator {
    
    static func createActor(from actorStorage: ActorStorage) -> ActorViewData {
        return .init(id: actorStorage.id, name: actorStorage.name)
    }
    
    static func createActorList(from actorStorageList: [ActorStorage]) -> [ActorViewData] {
        actorStorageList.map(createActor)
    }
}

