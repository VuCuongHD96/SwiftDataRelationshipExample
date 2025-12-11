//
//  ItemViewDataType.swift
//  SwiftDataRelationshipExample
//
//  Created by sun on 11/12/25.
//


protocol ItemViewDataType {
    
    associatedtype ChildItemViewDataType
    
    var id: String { get }
    var name: String { get }
    var childrenList: [ChildItemViewDataType] { get }
}
