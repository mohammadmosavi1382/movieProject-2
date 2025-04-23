//
//  CuostomTableViewCell.swift
//  movieProject
//
//  Created by MohammadHossein Ghadamyari on 2025-04-11.
//

import UIKit
import Alamofire

class CuostomTableViewCell: UITableViewCell {
    @IBOutlet var nameMoviLabel : UILabel!
    @IBOutlet var PublicationDateLabel : UILabel!
    @IBOutlet var posterMovieImageView : UIImageView!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
