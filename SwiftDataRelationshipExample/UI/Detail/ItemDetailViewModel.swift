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
    
    struct Input {
        let loadTrigger = PassthroughSubject<Void, Never>()
    }
    
    class Output: ObservableObject {
        @Published var name = ""
        @Published var childList: [any ItemViewDataType] = []
    }
}

extension ItemDetailViewModel: ViewModel {
    
    func transform(_ input: Input, cancelBag: CancelBag) -> Output {
        
        let output = Output()
        
        Just(itemDetailSource)
            .map(\.name)
            .assign(to: \.name, on: output)
            .store(in: cancelBag)
        
        input.loadTrigger
            .flatMap {
                switch itemDetailSource {
                case .actor:
                    return movieRepo.getList()
                        .map(MovieTranslator.createMovieList)
                        .asDriver()
                        .map { $0 as [any ItemViewDataType] }
                        .eraseToAnyPublisher()
                case .movie:
                    return actorRepo.getList()
                        .map(ActorTranslator.createActorList)
                        .asDriver()
                        .map { $0 as [any ItemViewDataType] }
                        .eraseToAnyPublisher()
                }
            }
            .assign(to: \.childList, on: output)
            .store(in: cancelBag)
        
        return output
    }
}
