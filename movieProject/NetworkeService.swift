//
//  NetworkeService.swift
//  movieProject
//
//  Created by MohammadHossein Ghadamyari on 2025-04-13.
//
import Foundation
import Alamofire
class appMovies{
   
    static let shared =  appMovies()
    private let apiKey = "c445f83abeb69ee6ee859edbc8889a06"
    private let bearerToken = " eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJjNDQ1ZjgzYWJlYjY5ZWU2ZWU4NTllZGJjODg4OWEwNiIsIm5iZiI6MTc0NDUxODg4OS42MjcsInN1YiI6IjY3ZmIzZWU5ZWMyMmJhM2I0OWQ5MjQxMiIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.-oXdxvxtHwlhxjPUSSZwP2tCEqyzW8gaeDS_AQbLEKA"
    private let baseURL = "https://api.themoviedb.org/3"

    
    
    func movies(completion: @escaping ([Movie]) -> Void){
        let apiKey = "c445f83abeb69ee6ee859edbc8889a06"
          let urlString = "https://api.themoviedb.org/3/movie/popular?api_key=\(apiKey)&language=en-US&page=1"
          guard let url = URL(string: urlString) else { return }
        let headers: HTTPHeaders = [
            "Authorization":"Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJlNzAyN2VjNzc0NzNmNDkyZTk1YzE0MmE4ZDYwOTEyYyIsIm5iZiI6MTc0MTMyNzgyNi40NzYsInN1YiI6IjY3Y2E4ZGQyMzBmNDQ0NGM2YjJiNDg4ZiIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.Hn4QSHyihVXRaEhZbqacUUvjF0dN2qtCiF91H5yv7zE",
            "accept": "application/json"
            ]
        AF.request(url, headers: headers).responseDecodable(of: MovieResponse.self){
            response in
            if let data = response.value{
                completion(data.results)
            } else {
                print("Error receiving data",response.error?.localizedDescription ?? "")
                completion([])
            }
        }
        
    }
}
