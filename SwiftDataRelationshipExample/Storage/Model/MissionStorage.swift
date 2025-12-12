//
//  MissionStorage.swift
//  ToDoLife
//
//  Created by Work on 22/10/24.
//

import SwiftData
import Foundation

@Model
class MovieStorage {
    @Attribute(.unique) var id: String
    var name: String

    // Bỏ inverse ở đây
    @Relationship
    var actors: [ActorStorage] = []

    init(id: String, name: String) {
        self.id = id
        self.name = name
    }
}
