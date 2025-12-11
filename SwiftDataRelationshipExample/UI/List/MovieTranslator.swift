//
//  MovieTranslator.swift
//  SwiftDataRelationshipExample
//
//  Created by sun on 8/12/25.
//

struct MovieTranslator {
    
    static func createMovie(from movieStorage: MovieStorage) -> MovieViewData {
        return .init(id: movieStorage.id, name: movieStorage.name)
    }
    
    static func createMovieList(from movieStorageList: [MovieStorage]) -> [MovieViewData] {
        movieStorageList.map(createMovie)
    }
}
