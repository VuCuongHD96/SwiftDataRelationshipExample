//
//  ItemViewDataType.swift
//  SwiftDataRelationshipExample
//
//  Created by sun on 11/12/25.
//

import Observation

@Observable
class ItemViewDataType: Identifiable, Equatable, Hashable {
   
    static func == (lhs: ItemViewDataType, rhs: ItemViewDataType) -> Bool {
        lhs.id == rhs.id
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
    
    typealias ChildItem = ItemViewDataType
    
    var id: String
    var name: String
    var childrenList: [ChildItem]
    var selected = false
    
    init(id: String, name: String, childrenList: [ChildItem]) {
        self.id = id
        self.name = name
        self.childrenList = childrenList
    }
}
