//
//  SearchServiceResponse.swift
//  ReactiveSearch
//
//  Created by Hiranmayee Mishra on 07/02/26.
//

struct SearchServiceResponse: Decodable {
    let items: [Repository]
}

struct Repository: Decodable {
    let name: String
}
