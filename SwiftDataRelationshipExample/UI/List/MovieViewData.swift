//
//  MovieViewData.swift
//  SwiftDataRelationshipExample
//
//  Created by sun on 11/12/25.
//

import Foundation

class MovieViewData: ItemViewDataType {
 
    init(name: String) {
        super.init(id: UUID().uuidString, name: name, childrenList: [])
    }
    
    init(id: String, name: String) {
        super.init(id: id, name: name, childrenList: [])
    }
}
