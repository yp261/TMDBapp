//
//  APIHandler.swift
//  TMBDapp
//
//  Created by Mateusz Morawski on 05/08/2025.
//

import Foundation


class APIHandler {
    static let shared = APIHandler()
    
    private let apiKey = "i dont have a key yet x)"
    private let baseURL = "https://api.themoviedb.org/3"
    
    
    private init() {}
    
    func fetchPopularFilms() async throws -> [Movie] {
        let URLString = "\(baseURL)/movie/popular/?api_key=\(apiKey)&language=en-US&page=1"
        guard let URL = URL(string: URLString) else {
            throw URLError(.badURL)
        }
        let (data, response) = try await URLSession.shared.data(from: URL)
        guard let HTTPResponse = response as? HTTPURLResponse, HTTPResponse.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }
        let decoder = JSONDecoder()
        let movies: [Movie] = try decoder.decode([Movie].self, from: data)
        return movies
    }
}
