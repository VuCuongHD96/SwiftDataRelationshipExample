//
//  ActorViewData.swift
//  SwiftDataRelationshipExample
//
//  Created by sun on 11/12/25.
//

import Foundation

struct ActorViewData: ItemViewDataType {
    
    let id: String
    let name: String
    var childrenList: [ChildItem] = []
    
    init(id: String, name: String) {
        self.id = id
        self.name = name
    }
    
    init(name: String) {
        self.init(id: UUID().uuidString, name: name)
    }
}
