//
//  MovieItemView.swift
//  SwiftDataRelationshipExample
//
//  Created by sun on 11/12/25.
//

import SwiftUI

struct MovieItemView: View {
   
    let movieViewData: MovieViewData
    
    var body: some View {
        Form {
            Text(movieViewData.name)
            Section("Actor") {
                actorList
            }
        }
    }
    
    private var actorList: some View {
        ForEach(movieViewData.childrenList, id: \.id) {
            Text($0.name)
        }
    }
}

#Preview {
    MovieItemView(movieViewData: .new)
}
