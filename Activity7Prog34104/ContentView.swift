//
//  ContentView.swift
//  Activity7Prog34104
//
//  Created by Gaganvir Bhullar on 2026-01-29.
//
import SwiftUI

struct ContentView: View {
    @ObservedObject var viewModel = ListingViewModel()

    var body: some View {
        NavigationView {
            List(viewModel.listings) { listing in
                VStack(alignment: .leading) {
                    Text(listing.address)
                        .font(.headline)
                    Text("Price: \(listing.price) • Realtor: \(listing.realtor)")
                        .font(.subheadline)
                    Text("Bedrooms: \(listing.bedrooms), Bathrooms: \(listing.bathrooms), Sqft: \(listing.sqft), Year: \(listing.yearBuilt)")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
            }
            .navigationTitle("Listings")
            .toolbar {
                NavigationLink(destination: AddListingView(viewModel: viewModel)) {
                    Image(systemName: "plus")
                }
            }
        }
        .onAppear {
            viewModel.fetchListings() // Load existing listings from the backend
        }
    }
}



