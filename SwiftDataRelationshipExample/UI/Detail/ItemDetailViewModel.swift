//
//  ItemDetailViewModel.swift
//  SwiftDataRelationshipExample
//
//  Created by sun on 11/12/25.
//

import Combine

struct ItemDetailViewModel {
    
    let itemDetailSource: ItemDetailSource
    
    let movieRepo = MovieRepositoryStorage()
    let actorRepo = ActorRepositoryStorage()
    
    let updateMovieUseCase = UpdateMovieUseCase()
    let updateActorUseCase = UpdateActorUseCase()
    
    struct Input {
        let loadTrigger = PassthroughSubject<Void, Never>()
        let saveTrigger = PassthroughSubject<Void, Never>()
    }
    
    class Output: ObservableObject {
        @Published var name = ""
        @Published var currentChildList: [ ItemViewDataType] = []
        @Published var linkList: [ ItemViewDataType] = []
    }
}

extension ItemDetailViewModel: ViewModel {
    
    func transform(_ input: Input, cancelBag: CancelBag) -> Output {
        
        let output = Output()
        
        Just(itemDetailSource)
            .map(\.name)
            .assign(to: \.name, on: output)
            .store(in: cancelBag)
        
        let currentChildListPublisher = Just(itemDetailSource)
            .map(\.childrenList)
        
        currentChildListPublisher
            .assign(to: \.currentChildList, on: output)
            .store(in: cancelBag)
        
        let totalChildListPublisher = input.loadTrigger
            .flatMap {
                switch itemDetailSource {
                case .actor:
                    return movieRepo.getList()
                        .map(MovieTranslator.createMovieList)
                        .asDriver()
                        .map { $0 as [ ItemViewDataType] }
                        .eraseToAnyPublisher()
                case .movie:
                    return actorRepo.getList()
                        .map(ActorTranslator.createActorList)
                        .asDriver()
                        .map { $0 as [ ItemViewDataType] }
                        .eraseToAnyPublisher()
                }
            }
        
        Publishers.CombineLatest(currentChildListPublisher, totalChildListPublisher)
            .map { currentChildList, totalChildList in
                let currentChildSet = Set(currentChildList.map(\.id))
                let totalChildSet = Set(totalChildList.map(\.id))
                let intersection = currentChildSet.intersection(totalChildSet)
                
                let result = totalChildList.map {
                    $0.selected = intersection.contains($0.id)
                    return $0
                }
                return result
            }
            .assign(to: \.linkList, on: output)
            .store(in: cancelBag)
        
        input.saveTrigger
            .sink {
                switch itemDetailSource {
                case .actor(let actor):
                    let copyActor = ActorViewData(id: itemDetailSource.id, name: itemDetailSource.name)
                    copyActor.childrenList = output.linkList.filter {
                        $0.selected
                    }
                    updateActorUseCase.updateActor(actor: copyActor)
                case .movie(let movie):
                    let copyMovie = MovieViewData(id: itemDetailSource.id, name: itemDetailSource.name)
                    copyMovie.childrenList = output.linkList.filter {
                        $0.selected
                    }
                    updateMovieUseCase.updateMovie(movie: copyMovie)
                }
            }
            .store(in: cancelBag)
        
        return output
    }
}
