//
//  ItemDetailView.swift
//  SwiftDataRelationshipExample
//
//  Created by sun on 11/12/25.
//

import SwiftUI

struct ItemDetailRowView: View {
    @Bindable var item: ItemViewDataType

    var body: some View {
        HStack {
            Toggle(item.name, isOn: $item.selected)
        }
    }
}

struct ItemDetailView: View {
    
    let input: ItemDetailViewModel.Input
    @ObservedObject var output: ItemDetailViewModel.Output
    let cancelBag = CancelBag()
    
    init(itemDetailSource: ItemDetailSource) {
        let viewModel = ItemDetailViewModel(itemDetailSource: itemDetailSource)
        let input = ItemDetailViewModel.Input()
        output = viewModel.transform(input, cancelBag: cancelBag)
        self.input = input
        self.input.loadTrigger.send()
    }
    
    var body: some View {
        Form {
            Text(output.name)
            Section("This child list section") {
                childListView(childList: output.currentChildList)
            }
            Section("Total child list section") {
                linkListView(linkList: output.linkList)
            }
        }
        .toolbar {
            Button("Save") {
                input.saveTrigger.send()
            }
        }
    }
    
    private func childListView(childList: [ ItemViewDataType]) -> some View {
        ForEach(childList, id: \.id) {
            Text($0.name)
        }
    }
    
    private func linkListView(linkList: [ ItemViewDataType]) -> some View {
        ForEach(linkList, id: \.id) { item in
            ItemDetailRowView(item: item)
        }
    }
}

//#Preview {
//    ItemDetailView(movieViewData: .new)
//}
