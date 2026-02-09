//
//  SearchView.swift
//  ReactiveSearch
//
//  Created by Hiranmayee Mishra on 07/02/26.
//
import SwiftUI

struct SearchView: View {

    @StateObject private var viewModel = SearchViewModel()

    var body: some View {
            VStack {
                TextField("Search repositories...", text: $viewModel.query)
                    .textFieldStyle(.roundedBorder)
                    .padding()
                if viewModel.isLoading {
                    ProgressView()
                        .padding()
                }
                List(viewModel.results, id: \.self) { item in
                    Text(item)
                }
            }
        }
    }

#Preview {
    SearchView()
}
