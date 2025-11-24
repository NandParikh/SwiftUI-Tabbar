//
//  City.swift
//  SwiftUITabBar
//
//  Created by                     Nand Parikh on 24/11/25.
//

import Foundation
struct City : Decodable
{
    let cityId: Int
    let name: String
    let landmarks: [Landmark]
}
