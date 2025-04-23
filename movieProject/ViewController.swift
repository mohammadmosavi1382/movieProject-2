//
//  ViewController.swift
//  movieProject
//
//  Created by MohammadHossein Ghadamyari on 2025-04-11.
//

import UIKit
import Alamofire 

class ViewController: UIViewController,UITableViewDataSource, UITableViewDelegate {

    @IBOutlet var tableView: UITableView!
    var movies: [Movie] = []
    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
        tableView.delegate = self
        appMovies.shared.movies{ [weak self] result in
            DispatchQueue.main.async {
                self?.movies = result
                self?.tableView.reloadData()
            }
            
        }
        // Do any additional setup after loading the view.
    }
        func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
            return movies.count
            
        }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 350
    }
        
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "ShowMovieDetail",
            let destination = segue.destination as? MovieDetailViewController,
           let indexPatch = tableView.indexPathForSelectedRow{
            destination.Movie = movies[indexPatch.row]
        }
            
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "MovieCell", for: indexPath) as! CuostomTableViewCell
        let movie = movies[indexPath.row]
        cell.nameMoviLabel.text = movie.title
        if let posterPath = movie.posterPath {
            let urlString = "https://image.tmdb.org/t/p/w200\(posterPath)"
            if let url = URL(string: urlString) {
                URLSession.shared.dataTask(with: url) { data, _, _ in
                    if let data = data {
                        DispatchQueue.main.async {
                            cell.posterMovieImageView.image = UIImage(data: data)
                        }
                    }
                }.resume()
            }
        }
    

            return cell
            
        }
        
        
    
    
}
