//
//  Listing.swift
//  Activity7Prog34104
//
//  Created by Gaganvir Bhullar on 2026-01-29.
//

import Foundation

struct Listing: Identifiable, Codable {
    var id: String
    var price: String
    var address: String
    var realtor: String
    var bedrooms: Int
    var bathrooms: Int
    var sqft: String
    var yearBuilt: Int
}

