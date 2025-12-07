//
//  ParkDetailViewController.swift
//  Assignment7
//
//  Created by user284642 on 12/2/25.
//

import UIKit

class ParkDetailViewController: UIViewController {

    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var stateLabel: UILabel!
    @IBOutlet weak var descriptionLabel: UILabel!
    @IBOutlet weak var backgroundImageView: UIImageView!

    var park: Park?

    override func viewDidLoad() {
        super.viewDidLoad()

        if let park = park {
            
            nameLabel.font = UIFont.boldSystemFont(ofSize: 28)
                stateLabel.font = UIFont.systemFont(ofSize: 22, weight: .semibold)
                descriptionLabel.font = UIFont.systemFont(ofSize: 18, weight: .regular)

                nameLabel.textColor = .white
                stateLabel.textColor = .white
                descriptionLabel.textColor = .white

                descriptionLabel.numberOfLines = 0
                descriptionLabel.textAlignment = .center
            
            nameLabel.text = park.name
            stateLabel.text = "State: \(park.state)"
            descriptionLabel.text = park.description
            title = park.name
            
            backgroundImageView.image = UIImage(named: park.imageName)
            backgroundImageView.contentMode = .scaleAspectFill
        }
    }
}
