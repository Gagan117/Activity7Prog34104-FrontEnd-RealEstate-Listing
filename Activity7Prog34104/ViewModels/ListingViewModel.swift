//
//  ListingViewModel.swift
//  Activity7Prog34104
//
//  Created by Gaganvir Bhullar on 2026-01-29.
//

import Foundation
import Combine

class ListingViewModel: ObservableObject {
    @Published var listings: [Listing] = []
    
    private let baseURL = "http://localhost:3000/listings" // fixed
    private let apiKey = "mysecretkey123"
    
    func fetchListings() {
        guard let url = URL(string: baseURL) else { return }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue(apiKey, forHTTPHeaderField: "x-api-key")
        
        URLSession.shared.dataTask(with: request) { data, response, error in
            if let data = data {
                if let decoded = try? JSONDecoder().decode([Listing].self, from: data) {
                    DispatchQueue.main.async {
                        self.listings = decoded
                    }
                } else {
                    print("Failed to decode listings")
                }
            } else if let error = error {
                print("Error fetching listings: \(error.localizedDescription)")
            }
        }.resume()
    }
    
    func addListing(_ listing: Listing, completion: @escaping (Bool) -> Void) {
        guard let url = URL(string: baseURL) else {  // use baseURL directly
            completion(false)
            return
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue(apiKey, forHTTPHeaderField: "x-api-key")

        do {
            request.httpBody = try JSONEncoder().encode(listing)
        } catch {
            print("Error encoding listing:", error)
            completion(false)
            return
        }

        URLSession.shared.dataTask(with: request) { [weak self] data, response, error in
            DispatchQueue.main.async {
                if let error = error {
                    print("Add listing error:", error)
                    completion(false)
                    return
                }

                guard let httpResponse = response as? HTTPURLResponse,
                      httpResponse.statusCode == 201 else {
                    print("Add listing failed with status:", (response as? HTTPURLResponse)?.statusCode ?? 0)
                    completion(false)
                    return
                }

                // Refresh the list immediately
                self?.fetchListings()
                completion(true)
            }
        }.resume()
    }
    
    func updateListing(_ listing: Listing, completion: @escaping (Bool) -> Void) {
        guard let url = URL(string: "\(baseURL)/\(listing.id)") else {
            completion(false)
            return
        }

        var request = URLRequest(url: url)
        request.httpMethod = "PUT"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue(apiKey, forHTTPHeaderField: "x-api-key")

        do {
            let data = try JSONEncoder().encode(listing)
            request.httpBody = data
        } catch {
            print("Error encoding listing for update:", error)
            completion(false)
            return
        }

        URLSession.shared.dataTask(with: request) { [weak self] data, response, error in
            DispatchQueue.main.async {
                if let error = error {
                    print("Update listing error:", error)
                    completion(false)
                    return
                }

                guard let httpResponse = response as? HTTPURLResponse,
                      (200...299).contains(httpResponse.statusCode) else {
                    completion(false)
                    return
                }

                // Refresh the listings from server
                self?.fetchListings()
                completion(true)
            }
        }.resume()
    }
    
    func deleteListing(_ listing: Listing) {
        guard let url = URL(string: "\(baseURL)/\(listing.id)") else { return }
        
        var request = URLRequest(url: url)
        request.httpMethod = "DELETE"
        request.setValue(apiKey, forHTTPHeaderField: "x-api-key")
        
        URLSession.shared.dataTask(with: request) { [weak self] data, response, error in
            DispatchQueue.main.async {
                if let error = error {
                    print("Delete listing error:", error)
                    return
                }
                
                guard let httpResponse = response as? HTTPURLResponse,
                      httpResponse.statusCode == 200 else {
                    print("Failed to delete listing")
                    return
                }
                
                // Remove from local list
                self?.listings.removeAll { $0.id == listing.id }
            }
        }.resume()
    }

}


