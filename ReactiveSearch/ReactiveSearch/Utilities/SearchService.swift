//
//  SearchService.swift
//  ReactiveSearch
//
//  Created by Hiranmayee Mishra on 07/02/26.
//
import Combine
import Foundation


final class SearchService: SearchServiceProtocol {    
    
    private let baseURL: String = "https://api.github.com/search/repositories"
    
    func search(query: String) -> AnyPublisher<[String], Error> {
        guard let encodeQuery = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
              let url = URL(string: "\(baseURL)?q=\(encodeQuery)") else {
            return Fail(error: URLError(.badURL)).eraseToAnyPublisher()
        }
        return URLSession.shared.dataTaskPublisher(for: url)
            .tryMap { data, response in
                guard let http = response as? HTTPURLResponse, 200..<300 ~= http.statusCode else {
                    throw URLError(.badServerResponse)
                }
                return data
            }
            .decode(type: SearchServiceResponse.self, decoder: JSONDecoder())
            .map { $0.items.map(\.name)}
            .eraseToAnyPublisher()
        
    }
}
