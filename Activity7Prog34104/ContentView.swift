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
            List {
                ForEach(viewModel.listings) { listing in
                    NavigationLink(destination: EditListingView(viewModel: viewModel, listing: listing)) {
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
                }
                .onDelete(perform: deleteListing) // ← swipe-to-delete
            }
            .navigationTitle("Listings")
            .toolbar {
                NavigationLink(destination: AddListingView(viewModel: viewModel)) {
                    Image(systemName: "plus")
                }
            }
        }
        .onAppear {
            viewModel.fetchListings()
        }
    }

    // Delete function
    private func deleteListing(at offsets: IndexSet) {
        offsets.forEach { index in
            let listing = viewModel.listings[index]
            viewModel.deleteListing(listing) // call the delete function from view model
        }
    }
}





