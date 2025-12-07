//
//  ParksViewController.swift
//  Assignment7
//
//  Created by user284642 on 12/2/25.
//

import UIKit

class ParksViewController: UIViewController, UITableViewDataSource, UITableViewDelegate {

    @IBOutlet weak var tableView: UITableView!

    let parks = ParkData.parks

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "National Parks"

        tableView.dataSource = self
        tableView.delegate = self
        tableView.separatorColor = UIColor.black.withAlphaComponent(1)
        if let bgImage = UIImage(named: "parksBackground") {
                let imageView = UIImageView(image: bgImage)
                imageView.contentMode = .scaleAspectFill
                imageView.frame = tableView.bounds
                tableView.backgroundView = imageView
            }
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return parks.count
    }

    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(withIdentifier: "parkCell", for: indexPath)

        let park = parks[indexPath.row]
        cell.textLabel?.font = UIFont.boldSystemFont(ofSize: 20)
        cell.detailTextLabel?.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        cell.textLabel?.textColor = .black
        cell.detailTextLabel?.textColor = .black
        cell.textLabel?.text = park.name
        cell.detailTextLabel?.text = park.state
        cell.backgroundColor = .clear
        return cell
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showParkDetail",
           let dest = segue.destination as? ParkDetailViewController,
           let indexPath = tableView.indexPathForSelectedRow {

            dest.park = parks[indexPath.row]
        }
    }
}
