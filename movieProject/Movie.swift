//
//  Movie.swift
//  movieProject
//
//  Created by MohammadHossein Ghadamyari on 2025-04-13.
//

import Foundation
struct Movie : Codable{
    let title: String
    let releaseDate: String
    let posterPath: String?
    let overview: String

    enum CodingKeys : String,CodingKey{
        case title
             case releaseDate = "release_date"
             case posterPath = "poster_path"
        case overview
    }
  

        
}
