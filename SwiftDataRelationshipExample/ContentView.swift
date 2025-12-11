//
//  ContentView.swift
//  SwiftDataRelationshipExample
//
//  Created by sun on 8/12/25.
//

import SwiftUI

struct ContentView: View {
    
    @State var input: ContentViewModel.Input
    @ObservedObject var output: ContentViewModel.Output
    let cancelBag = CancelBag()
    
    init() {
        let viewModel = ContentViewModel()
        let input = ContentViewModel.Input()
        output = viewModel.transform(input, cancelBag: cancelBag)
        self.input = input
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    movieList
                } header: {
                    Text("Movies")
                } footer: {
                    TextField("Input movie", text: $input.movieName)
                        .onSubmit {
                            input.insertMovieTrigger.send(input.movieName)
                            input.movieName = ""
                        }
                }
                Section {
                    actorList
                } header: {
                    Text("Actors")
                } footer: {
                    TextField("Input actor", text: $input.actorName)
                        .onSubmit {
                            input.insertActorTrigger.send(input.actorName)
                            input.actorName = ""
                        }
                }
            }
            .navigationDestination(item: $input.movieSelected, destination: MovieItemView.init)
        }
        .onAppear {
            input.loadTrigger.send()
        }
    }
    
    private var movieList: some View {
        ForEach(output.movies, id: \.id) { movie in
            Text(movie.name)
                .onTapGesture {
                    input.movieSelected = movie
                }
        }
    }
    
    private var actorList: some View {
        ForEach(output.actors, id: \.id) {
            Text($0.name)
        }
    }
}

#Preview {
    ContentView()
}
