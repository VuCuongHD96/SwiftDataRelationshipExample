//
//  ItemViewDataType.swift
//  SwiftDataRelationshipExample
//
//  Created by sun on 11/12/25.
//


protocol ItemViewDataType: Identifiable, Hashable {
    
    typealias ChildItem = Self
    
    var id: String { get }
    var name: String { get }
    var childrenList: [ChildItem] { get }
}
