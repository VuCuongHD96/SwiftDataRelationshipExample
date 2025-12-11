//
//  MovieViewData.swift
//  SwiftDataRelationshipExample
//
//  Created by sun on 11/12/25.
//

import Foundation

struct MovieViewData: Identifiable, Hashable, ItemViewDataType {
    
    typealias ChildItemViewDataType = ActorViewData
    
    let id: String
    let name: String
    var childrenList: [ChildItemViewDataType] = []

    init(id: String, name: String) {
        self.id = id
        self.name = name
    }
    
    init(name: String) {
        self.init(id: UUID().uuidString, name: name)
    }
    
    static var new: Self = .init(id: UUID().uuidString, name: "")
}
