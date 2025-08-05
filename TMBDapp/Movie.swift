//
//  movie.swift
//  TMBDapp
//
//  Created by Mateusz Morawski on 05/08/2025.
//

import Foundation

struct Movie: Codable, Identifiable {
    let id: Int
    let title: String
    let overview: String
    let runtime: Int
    let poster_path: String?
    let backdrop_path: String?
    let release_date: String?
    let vote_average: Double
    let genreIDs: [Int]
}
