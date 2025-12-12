//
//  ContentViewModel.swift
//  SwiftDataRelationshipExample
//
//  Created by sun on 8/12/25.
//

import Combine
import Foundation

enum ItemDetailSource: Identifiable, Hashable {
    
    case movie(MovieViewData)
    case actor(ActorViewData)
    
    var id: String {
        switch self {
        case .movie(let data): return data.id
        case .actor(let data): return data.id
        }
    }
    
    var name: String {
        switch self {
        case .movie(let data): return data.name
        case .actor(let data): return data.name
        }
    }
    
    var childrenList: [ ItemViewDataType] {
        switch self {
        case .movie(let movieViewData):
            return movieViewData.childrenList
        case .actor(let actorViewData):
            return actorViewData.childrenList
        }
    }
}

struct ContentViewModel: ViewModel {
    
    let movieRepo = MovieRepositoryStorage()
    let actorRepo = ActorRepositoryStorage()
    
    struct Input {
        var movieName = ""
        let insertMovieTrigger = PassthroughSubject<String, Never>()
        var actorName = ""
        let insertActorTrigger = PassthroughSubject<String, Never>()
        let loadTrigger = PassthroughSubject<Void, Never>()
        var itemDetailSelected: ItemDetailSource?
    }
    
    class Output: ObservableObject {
        @Published var movies: [MovieViewData] = []
        @Published var actors: [ActorViewData] = []
    }
    
    func transform(_ input: Input, cancelBag: CancelBag) -> Output {
        let output = Output()
        
        let insertMovieDone = input.insertMovieTrigger
            .handleEvents(receiveOutput: {
                let movie = MovieViewData(name: $0)
                movieRepo.insertMovie(movie: movie)
            })
            .mapToVoid()
        
        let reloadMovieTrigger = Publishers.Merge(input.loadTrigger, insertMovieDone)
        
        reloadMovieTrigger
            .flatMap {
                movieRepo.getList()
                    .asDriver()
            }
            .map(MovieTranslator.createMovieList)
            .assign(to: \.movies, on: output)
            .store(in: cancelBag)
        
        let insertActorDone = input.insertActorTrigger
            .handleEvents(receiveOutput: {
                let actor = ActorViewData(name: $0)
                actorRepo.insertActor(actor: actor)
                print("--- debug --- insertActorDone actor = \(dump(actor))")
            })
            .mapToVoid()
        
        let reloadActorTrigger = Publishers.Merge(input.loadTrigger, insertActorDone)
        
        reloadActorTrigger
            .flatMap {
                actorRepo.getList()
                    .asDriver()
            }
            .map(ActorTranslator.createActorList)
            .assign(to: \.actors, on: output)
            .store(in: cancelBag)
        
        return output
    }
}
