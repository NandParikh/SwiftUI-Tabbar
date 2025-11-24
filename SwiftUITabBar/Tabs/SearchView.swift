//
//  SearchView.swift
//  SwiftUITabBar
//
//  Created by                     Nand Parikh on 24/11/25.
//

import SwiftUI

struct SearchView: View {
    @State private var searchText : String = ""
    
    let fruits : [String] = ["Apple", "Banana", "Orange", "Mango", "Pineapple"]
    
    var filteredFruites : [String] {
        
        if searchText.isEmpty {
            return fruits
        }else{
            return fruits.filter {
                $0.lowercased().contains(searchText.lowercased())
            }
        }
    }
    
    var body: some View {
        // Must use Navigation Stack and .searchable to show the search bar
        NavigationStack {
            List(filteredFruites, id: \.self){ fruit in
                Text(fruit)
            }.searchable(text: $searchText)
                .navigationTitle("Search")
        }
    }
}

#Preview {
    SearchView()
}
