//
//  ItemListView.swift
//  AllanIOSFinal
//
//  Created by Allan Ntaate on 3/26/26.
//
 
import SwiftUI
 
struct ItemListView: View {
    @StateObject private var viewModel = ItemListViewModel()
    
    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading && viewModel.items.isEmpty {
                    ProgressView("Searching Flickr...")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else if let errorMessage = viewModel.errorMessage {
                    ContentUnavailableView(
                        "Something Went Wrong",
                        systemImage: "exclamationmark.triangle",
                        description: Text(errorMessage)
                    )
                } else if viewModel.items.isEmpty {
                    ContentUnavailableView(
                        "No Results",
                        systemImage: "magnifyingglass",
                        description: Text("Try searching for something like \"sunset\" or \"cat\".")
                    )
                } else {
                    List(viewModel.items) { item in
                        NavigationLink {
                            ItemDetails(item: item)
                        } label: {
                            ItemCell(item: item)
                        }
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle("Flickr Search")
            .searchable(
                text: $viewModel.searchText,
                prompt: "Search tags (e.g. porcupine, sunset)"
            )
        }
    }
}
