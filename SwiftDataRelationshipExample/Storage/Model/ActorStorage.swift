//
//  ActorStorage.swift
//  SwiftDataRelationshipExample
//
//  Created by sun on 11/12/25.
//

import SwiftData

@Model
class ActorStorage {
    
    var id: String
    var name: String
    var movies: [MovieStorage] = []
    
    init(id: String, name: String) {
        self.id = id
        self.name = name
    }
}
