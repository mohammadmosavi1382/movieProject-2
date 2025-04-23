//
//  MovieDetailViewController.swift
//  movieProject
//
//  Created by MohammadHossein Ghadamyari on 2025-04-15.
//

import UIKit

class MovieDetailViewController: UIViewController {
    var Movie : Movie?
    @IBOutlet var movieTittleLabel : UILabel!
    @IBOutlet var posterImageView : UIImageView!
    @IBOutlet var PublicationDateLabel : UILabel!
    @IBOutlet var MovieDescriptionLabel : UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        movieTittleLabel.text = Movie?.title
        PublicationDateLabel.text = Movie?.releaseDate
        MovieDescriptionLabel.text = Movie?.overview
        if let posterImageView = Movie?.posterPath,!posterImageView.isEmpty {
            let urlString = "https://image.tmdb.org/t/p/w500\(posterImageView)"
            if let url = URL(string: urlString){
                URLSession.shared.dataTask(with: url){data, _, _ in
                    if let data = data {
                        DispatchQueue.main.async {
                            self.posterImageView.image = UIImage(data: data)
                        }
                    }
                    
                }.resume()
            }
        }

 
    }
    

}
