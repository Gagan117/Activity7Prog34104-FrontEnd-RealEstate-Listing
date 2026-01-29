//
//  EditListingView.swift
//  Activity7Prog34104
//
//  Created by Gaganvir Bhullar on 2026-01-29.
//

import SwiftUI

struct EditListingView: View {
    @ObservedObject var viewModel: ListingViewModel
    var listing: Listing

    @State private var price: String
    @State private var address: String
    @State private var realtor: String
    @State private var bedrooms: String
    @State private var bathrooms: String
    @State private var sqft: String
    @State private var yearBuilt: String

    @Environment(\.presentationMode) var presentationMode

    init(viewModel: ListingViewModel, listing: Listing) {
        self.viewModel = viewModel
        self.listing = listing

        // Initialize state variables with current listing values
        _price = State(initialValue: listing.price)
        _address = State(initialValue: listing.address)
        _realtor = State(initialValue: listing.realtor)
        _bedrooms = State(initialValue: "\(listing.bedrooms)")
        _bathrooms = State(initialValue: "\(listing.bathrooms)")
        _sqft = State(initialValue: listing.sqft)
        _yearBuilt = State(initialValue: "\(listing.yearBuilt)")
    }

    var body: some View {
        Form {
            Section("Listing Info") {
                TextField("Price", text: $price)
                TextField("Address", text: $address)
                TextField("Realtor", text: $realtor)
                TextField("Bedrooms", text: $bedrooms)
                TextField("Bathrooms", text: $bathrooms)
                TextField("Sqft", text: $sqft)
                TextField("Year Built", text: $yearBuilt)
            }

            Section {
                Button("Save Changes") {
                    // 1. Build the updated listing object
                    let updatedListing = Listing(
                        id: listing.id,
                        price: price,
                        address: address,
                        realtor: realtor,
                        bedrooms: Int(bedrooms) ?? 0,
                        bathrooms: Int(bathrooms) ?? 0,
                        sqft: sqft,
                        yearBuilt: Int(yearBuilt) ?? 0
                    )

                    // 2. Call the view model's update function
                    viewModel.updateListing(updatedListing) { success in
                        if success {
                            // Close the view
                            presentationMode.wrappedValue.dismiss()
                        } else {
                            print("Failed to update listing")
                        }
                    }
                }
            }
        }
        .navigationTitle("Edit Listing")
    }
}


