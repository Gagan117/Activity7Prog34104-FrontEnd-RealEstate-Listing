//
//  ListingsView.swift
//  Activity7Prog34104
//
//  Created by Gaganvir Bhullar on 2026-01-29.
//

import SwiftUI

struct ListingsView: View {
    @StateObject private var viewModel = ListingViewModel()

    var body: some View {
        NavigationView {
            List(viewModel.listings) { listing in
                VStack(alignment: .leading, spacing: 5) {
                    Text(listing.address)
                        .font(.headline)
                    Text("Price: \(listing.price)")
                    Text("Realtor: \(listing.realtor)")
                    Text("Bedrooms: \(listing.bedrooms), Bathrooms: \(listing.bathrooms)")
                    Text("Sqft: \(listing.sqft), Year Built: \(listing.yearBuilt)")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .padding(5)
            }
            .navigationTitle("Listings")
            .onAppear {
                viewModel.fetchListings()
            }
        }
    }
}

