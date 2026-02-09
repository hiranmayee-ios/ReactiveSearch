//
//  SearchViewModel.swift
//  ReactiveSearch
//
//  Created by Hiranmayee Mishra on 07/02/26.
//

import Foundation
import Combine

protocol SearchServiceProtocol {
    func search(query: String) -> AnyPublisher<[String], Error>
}

final class SearchViewModel: ObservableObject {
    @Published var query: String = ""
    @Published var results: [String] = []
    @Published var isLoading: Bool = false
    
    private var cancellables = Set<AnyCancellable>()
    private let service: SearchServiceProtocol
    
    init(service: SearchServiceProtocol = SearchService()) {
        self.service = service
        bindSearch()
    } 
    
    func bindSearch() {
        $query
            .debounce(for: .milliseconds(500), scheduler: RunLoop.main)
            .removeDuplicates()
            .handleEvents(receiveOutput: {_ in
                self.isLoading = true
            })
            .flatMap { [service] query in
                self.service.search(query: query)
                    .catch { _ in
                                Just([])
                    }
            }
            .receive(on: RunLoop.main)
            .sink(receiveValue: { [weak self] fetchedData in
                self?.results = fetchedData
                self?.isLoading = false
            })
            .store(in: &cancellables)
    }
}
