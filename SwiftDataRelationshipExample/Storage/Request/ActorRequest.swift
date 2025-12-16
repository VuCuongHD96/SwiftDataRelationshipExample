//
//  ActorRequest.swift
//  SwiftDataRelationshipExample
//
//  Created by sun on 11/12/25.
//

import SwiftData
import Foundation

struct ActorRequest: SwiftDataBaseRequestType {

    typealias T = ActorStorage
    var request = FetchDescriptor<T>()

    init() { }
    
    init(id: String) {
        let predicate = #Predicate<T> {
            $0.id == id
        }
        request.predicate = predicate
    }
}
