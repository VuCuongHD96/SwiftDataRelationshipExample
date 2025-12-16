//
//  ActorStorage.swift
//  SwiftDataRelationshipExample
//
//  Created by sun on 11/12/25.
//

import SwiftData

@Model
class ActorStorage {
    
    @Attribute(.unique) var id: String
    var name: String

    @Relationship(inverse: \MovieStorage.actors)
    var movies: [MovieStorage] = []

    init(id: String, name: String) {
        self.id = id
        self.name = name
    }
}
