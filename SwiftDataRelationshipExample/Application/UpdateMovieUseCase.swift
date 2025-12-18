//
//  UpdateMovieUseCase.swift
//  SwiftDataRelationshipExample
//
//  Created by sun on 16/12/25.
//

import Foundation

struct UpdateMovieUseCase {
    
    let movieRepo = MovieRepositoryStorage()
    let actorRepo = ActorRepositoryStorage()

    func updateMovie(movie: MovieViewData) {
        let actorIDList = movie.childrenList.map(\.id)
        let actorStorageList = actorIDList.compactMap {
            actorRepo.getActor(id: $0)
        }
        if let movieStorage = movieRepo.getMovieStorerage(movie.id) {
            movieStorage.actors.removeAll()
            movieStorage.actors.append(contentsOf: actorStorageList)
            movieRepo.insert(object: movieStorage)
        }
    }
}
