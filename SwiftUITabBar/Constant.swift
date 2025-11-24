//
//  Constant.swift
//  SwiftUITabBar
//
//  Created by                     Nand Parikh on 24/11/25.
//

import Foundation
struct BundleDecoder{
    static func decodeLandMarkCities() -> [City]{
        let landmarkJson = Bundle.main.path(forResource: "landmarks", ofType: "json")
        let landmark = try! Data(contentsOf: URL(fileURLWithPath: landmarkJson!), options: .alwaysMapped)
        return try! JSONDecoder().decode([City].self, from: landmark)
    }
}
