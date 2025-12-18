//
//  ActorTranslator.swift
//  SwiftDataRelationshipExample
//
//  Created by sun on 11/12/25.
//


struct ActorTranslator {
    
    static func createMovieViewData(movieStorage: MovieStorage) -> MovieViewData {
        .init(id: movieStorage.id, name: movieStorage.name)
    }
    
    static func createMovieViewDataList(from movieStorageList: [MovieStorage]) -> [MovieViewData] {
        movieStorageList.map(createMovieViewData)
    }
    
    static func createActor(from actorStorage: ActorStorage) -> ActorViewData {
        let movieViewDataList = createMovieViewDataList(from: actorStorage.movies)
        let actor = ActorViewData.init(id: actorStorage.id, name: actorStorage.name)
        actor.childrenList.append(contentsOf: movieViewDataList)
        return actor
    }
    
    static func createActorList(from actorStorageList: [ActorStorage]) -> [ActorViewData] {
        actorStorageList.map(createActor)
    }
}
