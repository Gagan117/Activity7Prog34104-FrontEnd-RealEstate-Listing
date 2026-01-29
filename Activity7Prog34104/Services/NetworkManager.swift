//
//  NetworkManager.swift
//  Activity7Prog34104
//
//  Created by Gaganvir Bhullar on 2026-01-29.
//

import Foundation
import Combine

class NetworkManager: ObservableObject {
    @Published var listings: [Listing] = []
    private let baseURL = "http://localhost:3000"
    private let apiKey = "mysecretkey123" // same as your server

    func fetchListings() {
        guard let url = URL(string: "\(baseURL)/listings") else { return }

        var request = URLRequest(url: url)
        request.setValue(apiKey, forHTTPHeaderField: "x-api-key")

        URLSession.shared.dataTask(with: request) { data, response, error in
            if let data = data {
                do {
                    let decoded = try JSONDecoder().decode([Listing].self, from: data)
                    DispatchQueue.main.async {
                        self.listings = decoded
                    }
                } catch {
                    print("Decoding error:", error)
                }
            } else if let error = error {
                print("Fetch error:", error)
            }
        }.resume()
    }
}

