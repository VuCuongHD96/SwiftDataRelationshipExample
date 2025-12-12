//
//  MovieViewData.swift
//  SwiftDataRelationshipExample
//
//  Created by sun on 11/12/25.
//

import Foundation

class MovieViewData: ItemViewDataType {
    
//    let id: String
//    let name: String
//    var childrenList: [ChildItem] = []
//    
//    init(id: String, name: String) {
//        self.id = id
//        self.name = name
//    }
//    
//    init(name: String) {
//        self.init(id: UUID().uuidString, name: name)
//    }
    
//    static var new: Self = .init(id: UUID().uuidString, name: "", childrenList: false)
    
    init(name: String) {
        super.init(id: UUID().uuidString, name: name, childrenList: [])
    }
    
    init(id: String, name: String) {
        super.init(id: id, name: name, childrenList: [])
    }
}
