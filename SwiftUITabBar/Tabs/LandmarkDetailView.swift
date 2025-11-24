//
//  LandmarkDetailView.swift
//  SwiftUITabBar
//
//  Created by                     Nand Parikh on 24/11/25.
//

import SwiftUI

struct LandmarkDetailView: View {
    let landmark : Landmark
    var body: some View {
        NavigationStack{
            VStack(alignment : .leading){
                Image(landmark.photo)
                    .resizable()
                    .frame(maxWidth: .infinity, maxHeight: 200)
                    
//                    .frame(width: .infinity, height: 200)
                Text(landmark.description)
                    .foregroundStyle(.secondary)
                    .padding(.horizontal)
                Spacer()
            }
            .navigationTitle(landmark.name)
        }
        
    }
}   

#Preview {
    LandmarkDetailView(
        landmark: Landmark(
            landmarkId: 1,
            name: "test",
            photo: "goi",
            description: "test description"
        )
    )

}
