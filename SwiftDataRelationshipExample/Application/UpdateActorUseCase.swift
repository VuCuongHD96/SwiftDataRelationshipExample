//
//  UpdateActorUseCase.swift
//  SwiftDataRelationshipExample
//
//  Created by sun on 18/12/25.
//


struct UpdateActorUseCase {
    
    let movieRepo = MovieRepositoryStorage()
    let actorRepo = ActorRepositoryStorage()

    func updateActor(actor: ActorViewData) {
        let movieIDList = actor.childrenList.map(\.id)
        let actorStorageList = movieIDList.compactMap {
            movieRepo.getMovieStorerage($0)
        }
        if let actorStorage = actorRepo.getActor(id: actor.id) {
            actorStorage.movies.removeAll()
            actorStorage.movies.append(contentsOf: actorStorageList)
            actorRepo.insert(object: actorStorage)
        }
    }
}
