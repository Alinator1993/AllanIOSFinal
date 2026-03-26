//
//  ItemListViewModel.swift
//  AllanIOSFinal
//
//  Created by Allan Ntaate on 3/26/26.
//
 
import Foundation
import Combine
 
@MainActor
final class ItemListViewModel: ObservableObject {
    
    @Published var searchText: String = "porcupine"
    @Published var items: [FlickrItem] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    private let networkManager: Networking
    private var cancellables = Set<AnyCancellable>()
    
    init(networkManager: Networking = NetworkManager()) {
        self.networkManager = networkManager
        setupSearchSubscriber()
    }
    
    private func setupSearchSubscriber() {
        $searchText
            .debounce(for: .milliseconds(300), scheduler: RunLoop.main)
            .removeDuplicates()
            .sink { [weak self] query in
                guard let self else { return }
                Task {
                    await self.fetchItems(for: query)
                }
            }
            .store(in: &cancellables)
    }
    
    func fetchItems(for query: String) async {
        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        
        // Clear results if search is empty
        guard !trimmed.isEmpty else {
            items = []
            errorMessage = nil
            return
        }
        
        guard let urlString = Constant.searchURL(for: trimmed) else {
            errorMessage = "Invalid search URL."
            return
        }
        
        isLoading = true
        errorMessage = nil
        
        do {
            // Flickr returns a SINGLE FlickrFeed object, not an array
            let feed = try await networkManager.fetchData(from: urlString, as: FlickrFeed.self)
            items = feed.items
        } catch {
            errorMessage = "Failed to load images. Please try again."
            print(" Fetch error: \(error)")
        }
        
        isLoading = false
    }
}

