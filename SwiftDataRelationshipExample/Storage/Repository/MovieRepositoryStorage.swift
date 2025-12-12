//
//  MovieRepositoryStorage.swift
//  ToDoLife
//
//  Created by Work on 12/9/24.
//

import Foundation
import Combine

struct MovieRepositoryStorage: SwiftDataBaseRepositoryType {
    
    typealias T = MovieStorage
    
    func getList() -> Observable<[T]> {
        let request = MovieRequest()
        return getList(input: request)
    }
    
    func insertMovie(movie: MovieViewData) {
        let movieStorage = MovieStorage(id: movie.id, name: movie.name)
        movieStorage.actors = movie.childrenList.map {
            .init(id: $0.id, name: $0.name)
        }
        insert(object: movieStorage)
    }
    
    func getMovieStorerage(_ movieID: String) -> T? {
        let request = MovieRequest(movieID: movieID)
        return getObject(input: request)
    }
    
    func updateMovie(movie: MovieViewData) {
        if let movieStorage = getMovieStorerage(movie.id) {
            movieStorage.actors = movie.childrenList.map {
                .init(id: $0.id, name: $0.name)
            }
        }
    }
}
