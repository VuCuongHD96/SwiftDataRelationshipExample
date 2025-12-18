//
//  MovieTranslator.swift
//  SwiftDataRelationshipExample
//
//  Created by sun on 8/12/25.
//

struct MovieTranslator {
    
    static func createMovie(from movieStorage: MovieStorage) -> MovieViewData {
        let actorViewData = ActorTranslator.createActorList(from: movieStorage.actors)
        let movieViewData = MovieViewData(id: movieStorage.id, name: movieStorage.name)
        movieViewData.childrenList.append(contentsOf: actorViewData)
        return movieViewData
    }
    
    static func createMovieList(from movieStorageList: [MovieStorage]) -> [MovieViewData] {
        movieStorageList.map(createMovie)
    }
}
