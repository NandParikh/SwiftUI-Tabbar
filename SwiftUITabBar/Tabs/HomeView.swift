//
//  HomeView.swift
//  SwiftUITabBar
//
//  Created by                     Nand Parikh on 24/11/25.
//

import SwiftUI

struct HomeView: View {
    let cities = BundleDecoder.decodeLandMarkCities()
    
    var body: some View {
        
        NavigationStack{
            List{
                ForEach(cities, id: \.cityId) { city in
                    Section(header: Text(city.name)) {
                        ForEach(city.landmarks, id : \.landmarkId){ landmark in
                            
                            NavigationLink(destination: LandmarkDetailView(landmark: landmark)) {
                                
                                HStack{
                                    Image(landmark.photo)
                                        .resizable()
                                        .frame(width: 50, height: 50)
                                        .clipShape(Circle())
                                    Text(landmark.name)
                                }
                                
                            }
                        }
                    }
                }
            }
            .navigationTitle("City Landmarks")
        }
    }
}

#Preview {
    HomeView()
}
