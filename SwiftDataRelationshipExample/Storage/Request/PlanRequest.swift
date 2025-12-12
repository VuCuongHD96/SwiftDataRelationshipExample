//
//  PlanRequest.swift
//  ToDoLife
//
//  Created by Work on 17/8/24.
//

import SwiftData
import Foundation

struct MovieRequest: SwiftDataBaseRequestType {

    typealias T = MovieStorage
    var request = FetchDescriptor<T>()

    init() { }
    
    init(movieID: String) {
        let predicate = #Predicate<T> {
            $0.id == movieID
        }
        request = FetchDescriptor<T>(predicate: predicate)
    }
}
