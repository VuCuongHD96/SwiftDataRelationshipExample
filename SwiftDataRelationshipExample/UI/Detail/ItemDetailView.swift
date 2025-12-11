//
//  ItemDetailView.swift
//  SwiftDataRelationshipExample
//
//  Created by sun on 11/12/25.
//

import SwiftUI

struct ItemDetailView: View {
    
    @State var input: ItemDetailViewModel.Input
    @ObservedObject var output: ItemDetailViewModel.Output
    let cancelBag = CancelBag()
    
    init(itemDetailSource: ItemDetailSource) {
        let viewModel = ItemDetailViewModel(itemDetailSource: itemDetailSource)
        let input = ItemDetailViewModel.Input()
        output = viewModel.transform(input, cancelBag: cancelBag)
        input.loadTrigger.send()
        self.input = input
    }
    
    var body: some View {
        Form {
            Text(output.name)
            Section("Section Header") {
                actorList
            }
        }
    }
    
    private var actorList: some View {
        ForEach(output.childList, id: \.id) {
            Text($0.name)
        }
    }
}

//#Preview {
//    ItemDetailView(movieViewData: .new)
//}
