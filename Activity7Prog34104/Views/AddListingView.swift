//
//  AddListingView.swift
//  Activity7Prog34104
//
//  Created by Gaganvir Bhullar on 2026-01-29.
//

import SwiftUI

struct AddListingView: View {
    @ObservedObject var viewModel: ListingViewModel
    
    @State private var id = ""
    @State private var price = ""
    @State private var address = ""
    @State private var realtor = ""
    @State private var bedrooms = ""
    @State private var bathrooms = ""
    @State private var sqft = ""
    @State private var yearBuilt = ""

    var body: some View {
        Form {
            Section("Listing Info") {
                TextField("ID", text: $id)
                TextField("Price", text: $price)
                TextField("Address", text: $address)
                TextField("Realtor", text: $realtor)
                TextField("Bedrooms", text: $bedrooms)
                TextField("Bathrooms", text: $bathrooms)
                TextField("Sqft", text: $sqft)
                TextField("Year Built", text: $yearBuilt)
            }
            
            Section {
                Button("Add Listing") {
                    // Build a Listing object
                    let newListing = Listing(
                        id: id,
                        price: price,
                        address: address,
                        realtor: realtor,
                        bedrooms: Int(bedrooms) ?? 0,
                        bathrooms: Int(bathrooms) ?? 0,
                        sqft: sqft,
                        yearBuilt: Int(yearBuilt) ?? 0
                    )
                    
                    // Call the addListing function
                    viewModel.addListing(newListing) { success in
                        if success {
                            // Clear the form fields
                            id = ""
                            price = ""
                            address = ""
                            realtor = ""
                            bedrooms = ""
                            bathrooms = ""
                            sqft = ""
                            yearBuilt = ""
                        } else {
                            print("Failed to add listing")
                        }
                    }
                }
            }
        }
        .navigationTitle("Add Listing")
    }
}



