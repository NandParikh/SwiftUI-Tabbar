//
//  ContentView.swift
//  SwiftUITabBar
//
//  Created by                     Nand Parikh on 24/11/25.
//

import SwiftUI

struct ContentView: View {
    @State private var defaultView : Int = 2
    var body: some View {
        
        // Use selection for default selection
        // Use .tag for showing default tab
        // Use .accentColor to change tab color
        // Use .tabItem with Text and Image for create tab for TabView
        
        TabView(selection : $defaultView) {
            HomeView()
                .tabItem {
                    Text("Home")
                    Image(systemName: "house")
                }.tag(0)
            
            MessageView()
                .tabItem {
                    Text("Message")
                    Image(systemName: "message")
                }.tag(1)
            
            SearchView()
                .tabItem {
                    Text("Search")
                    Image(systemName: "magnifyingglass")
                }.tag(2)
            
            PlayView()
                .tabItem {
                    Text("Play")
                    Image(systemName: "play")
                }.tag(3)
            
            
            MessageView()
                .tabItem {
                    Text("Message")
                    Image(systemName: "message")
                }.tag(4)
            
            MessageView()
                .tabItem {
                    Text("Message")
                    Image(systemName: "message")
                }.tag(5)
            
            MessageView()
                .tabItem {
                    Text("Message")
                    Image(systemName: "message")
                }.tag(6)
        }.accentColor(.red)        
    }
}

#Preview {
    ContentView()
}
